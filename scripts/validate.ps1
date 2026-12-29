<#
.SYNOPSIS
  One-call validation across the learnCoreSkills repos: lint -> typecheck -> test -> coverage (+ build).
.DESCRIPTION
  Full output goes to a log file per step; the console only shows OK/FAIL and, on failure, the last
  lines of that step's log. Stops at the first failing step. Last line is always ALL PASS or FAIL: ...
  Repos with a `test:full` script (mathematics): `test` is the quick everyday run (English, one seed);
  -Full, or a run with coverage, plays every language and seed.
.EXAMPLE
  .\validate.ps1                       # all repos, full suite
  .\validate.ps1 -Repo app -Quick      # app: lint + typecheck + test only
  .\validate.ps1 -Repo mathematics -Build
  .\validate.ps1 -Repo mathematics -Activity mental-addition   # one activity: lint + boundaries + its tests + catalogue check
  .\validate.ps1 -Repo mathematics -Changed                    # only activities changed vs HEAD + catalogue check
#>
param(
    [ValidateSet("all", "specs", "app", "blog", "mathematics")]
    [string]$Repo = "all",
    [switch]$Quick,   # skip coverage
    [switch]$Full,    # every language and seed where the repo has `test:full` (nightly, before a push)
    [switch]$Build,   # also run `npm run build` where the repo defines one
    [string]$Activity = "",   # mathematics only: validate one activity folder (spec 072, SC-006)
    [switch]$Changed, # mathematics only: validate just the activities changed vs git HEAD (spec 072, US4)
    [int]$TailLines = 25
)

$Root = Split-Path (Split-Path $PSScriptRoot)
$Paths = @{
    specs       = Join-Path $Root "specs"
    app         = Join-Path $Root "app"
    blog        = Join-Path $Root "blog"
    mathematics = Join-Path $Root "subjects\mathematics"
}
$LogDir = Join-Path ([IO.Path]::GetTempPath()) "lcs-validate"
New-Item -ItemType Directory -Path $LogDir -Force | Out-Null

# Single-activity mode (spec 072): lint (ESLint + activity boundary check) -> the activity's own Vitest
# project -> catalogue check (when the subject defines `catalogue:check`). Fast: no coverage, no full suite.
if ($Activity -ne "") {
    if ($Repo -ne "mathematics") {
        Write-Host "-Activity needs -Repo mathematics"
        Write-Host "FAIL: usage/-Activity"
        exit 1
    }
    $dir = $Paths["mathematics"]
    if (-not (Test-Path (Join-Path $dir "islands\*\activities\$Activity"))) {
        Write-Host "no such activity folder: islands\*\activities\$Activity"
        Write-Host "FAIL: mathematics/activity-not-found"
        exit 1
    }
    $pkg = Get-Content (Join-Path $dir "package.json") -Raw | ConvertFrom-Json
    $activitySteps = @(
        @{ Name = "lint"; Cmd = "npm run lint" },
        @{ Name = "test"; Cmd = "npm run test:activity -- $Activity" }
    )
    if ($pkg.scripts.PSObject.Properties["catalogue:check"]) {
        $activitySteps += @{ Name = "catalogue"; Cmd = "npm run catalogue:check" }
    }
    foreach ($step in $activitySteps) {
        $log = Join-Path $LogDir "mathematics-$Activity-$($step.Name).log"
        Write-Host "==> mathematics/$($step.Name) ($Activity)" -NoNewline
        Push-Location $dir
        cmd /c "$($step.Cmd) > `"$log`" 2>&1"
        $code = $LASTEXITCODE
        Pop-Location
        if ($code -ne 0) {
            Write-Host "  FAIL" -ForegroundColor Red
            Get-Content $log -Tail $TailLines
            Write-Host "(full log: $log)"
            Write-Host "FAIL: mathematics/$($step.Name)"
            exit 1
        }
        Write-Host "  OK" -ForegroundColor Green
    }
    Write-Host "ALL PASS"
    exit 0
}

# Changed mode (spec 072, US4): validate only the activities that differ from git HEAD (scripts/changedActivities.ts),
# plus `catalogue:check` when the subject defines it. Version-bump warnings are printed but never fail.
if ($Changed) {
    if ($Repo -ne "mathematics") {
        Write-Host "-Changed needs -Repo mathematics"
        Write-Host "FAIL: usage/-Changed"
        exit 1
    }
    $dir = $Paths["mathematics"]
    Push-Location $dir
    $json = (cmd /c "npm run -s activities:changed 2>nul") -join ""
    Pop-Location
    try { $chg = $json | ConvertFrom-Json -ErrorAction Stop } catch {
        Write-Host "could not read changed activities: $json"
        Write-Host "FAIL: mathematics/changed"
        exit 1
    }
    $pkg = Get-Content (Join-Path $dir "package.json") -Raw | ConvertFrom-Json
    $changedSteps = @(@{ Name = "lint"; Cmd = "npm run lint" })
    foreach ($id in @($chg.activities)) {
        if (Test-Path (Join-Path $dir "islands\*\activities\$id")) {
            $changedSteps += @{ Name = "test-$id"; Cmd = "npm run test:activity -- $id" }
        }
    }
    if ($pkg.scripts.PSObject.Properties["catalogue:check"]) {
        $changedSteps += @{ Name = "catalogue"; Cmd = "npm run catalogue:check" }
    }
    Write-Host "changed activities: $((@($chg.activities)) -join ', ')  catalogue changed: $($chg.catalogue)"
    foreach ($step in $changedSteps) {
        $log = Join-Path $LogDir "mathematics-changed-$($step.Name).log"
        Write-Host "==> mathematics/$($step.Name)" -NoNewline
        Push-Location $dir
        cmd /c "$($step.Cmd) > `"$log`" 2>&1"
        $code = $LASTEXITCODE
        Pop-Location
        if ($code -ne 0) {
            Write-Host "  FAIL" -ForegroundColor Red
            Get-Content $log -Tail $TailLines
            Write-Host "(full log: $log)"
            Write-Host "FAIL: mathematics/$($step.Name)"
            exit 1
        }
        Write-Host "  OK" -ForegroundColor Green
    }
    if ($pkg.scripts.PSObject.Properties["activities:versions"]) {
        Push-Location $dir
        cmd /c "npm run -s activities:versions 2>&1" | ForEach-Object { Write-Host $_ -ForegroundColor Yellow }
        Pop-Location
    }
    Write-Host "ALL PASS"
    exit 0
}

$steps = @("lint", "typecheck", "test")
if (-not $Quick) { $steps += "coverage" }
if ($Build) { $steps += "build" }

$repos = if ($Repo -eq "all") { $Paths.Keys | Sort-Object } else { @($Repo) }

foreach ($r in $repos) {
    $dir = $Paths[$r]
    $pkg = Get-Content (Join-Path $dir "package.json") -Raw | ConvertFrom-Json
    foreach ($s in $steps) {
        if (-not $pkg.scripts.PSObject.Properties[$s]) { continue }   # repo doesn't define this step
        $run = $s
        if ($s -eq "test" -and $pkg.scripts.PSObject.Properties["test:full"]) {
            if (-not $Quick) { continue }   # coverage runs the full suite
            if ($Full) { $run = "test:full" }
        }
        $log = Join-Path $LogDir "$r-$s.log"
        Write-Host "==> $r/$s" -ForegroundColor Cyan
        Write-Host "    > cd $dir ; npm run $run" -ForegroundColor DarkGray
        Push-Location $dir
        # Stream the command's output live (and keep a full copy in the log file).
        cmd /c "npm run $run 2>&1" | ForEach-Object { "$_" } | Tee-Object -FilePath $log | ForEach-Object { Write-Host "    $_" }
        $code = $LASTEXITCODE
        Pop-Location
        if ($code -ne 0) {
            Write-Host "  FAIL" -ForegroundColor Red
            Write-Host "(full log: $log)"
            Write-Host "FAIL: $r/$s"
            exit 1
        }
        Write-Host "==> $r/$s OK" -ForegroundColor Green
    }
}
Write-Host "ALL PASS"
