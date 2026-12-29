<#
.SYNOPSIS
  Validate, commit and push every changed repo (specs, app, blog, mathematics) to main.
.DESCRIPTION
  Per repo with changes: validate.ps1 -> git add -A -> refuse if a token-looking string is staged
  -> commit (message + Co-Authored-By trailer) -> pull --rebase -> push origin main.
  Stops at the first failing step. Last line: SHIPPED: <repos> | NOTHING TO SHIP | DRY RUN | FAIL: <repo>/<step>
.EXAMPLE
  .\ship.ps1 -Message "feat(069): activity tasks"
  .\ship.ps1 -Message "fix: lint" -Repo app -Quick
#>
param(
    [Parameter(Mandatory)][string]$Message,
    [ValidateSet("all", "specs", "app", "blog", "mathematics")][string]$Repo = "all",
    [switch]$Quick,    # skip coverage in validation
    [switch]$DryRun,   # list changed repos only
    [string]$Trailer = "", # full "Co-Authored-By: ..." line; default is model-neutral
    [switch]$NoPrompt,     # accepted for unattended callers; ship never prompts
    [string]$Tag = "",     # tag every shipped repo with this name and push the tag
    [string[]]$Trailers = @()  # extra trailer lines
)

. (Join-Path $PSScriptRoot "github-common.ps1")

# Without git on PATH every `git` call fails silently and a repo looks "clean". Stop instead.
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "FAIL: git not on PATH (add C:\Program Files\Git\cmd to PATH for this shell)"
    exit 1
}

$trailer = if ($Trailer) { $Trailer } else { "Co-Authored-By: Claude <noreply@anthropic.com>" }
$secretPattern = 'ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|discord(app)?\.com/api/webhooks/\d+/[\w-]{20,}'
$repos = if ($Repo -eq "all") { $RepoPaths.Keys | Sort-Object } else { @($Repo) }
$shipped = @()

foreach ($r in $repos) {
    $dir = $RepoPaths[$r]
    $changes = @(git -C $dir status --porcelain)
    if ($changes.Count -eq 0) {
        # Clean tree, but earlier commits may still be unpushed: push them, nothing else.
        $auth = Get-GitAuthArgs
        git -C $dir @auth fetch -q origin main
        $ahead = [int](git -C $dir rev-list --count "origin/main..HEAD")
        if ($ahead -eq 0 -or $DryRun) { Write-Host "$r  clean"; continue }
        Write-Host "$r  clean, $ahead unpushed commit(s)"
        if ($Tag) {   # unattended run: nothing unvalidated reaches main
            $validateArgs = @("-Repo", $r, "-Full"); if ($Quick) { $validateArgs += "-Quick" }
            & powershell -NoProfile -File (Join-Path $PSScriptRoot "validate.ps1") @validateArgs
            if ($LASTEXITCODE -ne 0) { exit 1 }
        }
        git -C $dir @auth push -q origin HEAD:main
        if ($LASTEXITCODE -ne 0) { Write-Host "FAIL: $r/push"; exit 1 }
        $shipped += "$r@$(git -C $dir rev-parse --short HEAD)"
        Write-Host "$r  pushed" -ForegroundColor Green
        if ($Tag) {
            git -C $dir tag -f $Tag
            git -C $dir @auth push -q -f origin "refs/tags/$Tag"
            if ($LASTEXITCODE -ne 0) { Write-Host "FAIL: $r/tag"; exit 1 }
        }
        continue
    }
    Write-Host "$r  $($changes.Count) changed"
    if ($DryRun) { continue }

    # 1. validate (prints its own FAIL line on failure)
    $validateArgs = @("-Repo", $r, "-Full")   # before a push: every language and seed
    if ($Quick) { $validateArgs += "-Quick" }
    & powershell -NoProfile -File (Join-Path $PSScriptRoot "validate.ps1") @validateArgs
    if ($LASTEXITCODE -ne 0) { exit 1 }

    # 2. stage, then refuse if a token leaked into the diff
    git -C $dir add -A
    if (git -C $dir diff --cached -U0 | Select-String -Pattern $secretPattern -Quiet) {
        git -C $dir reset -q
        Write-Host "FAIL: $r/secret-scan (token-like string in staged diff; unstaged, nothing committed)"
        exit 1
    }

    # 3. commit with the message file (UTF-8 without BOM)
    $msgFile = Join-Path $env:TEMP "lcs-commit-$r.txt"
    [IO.File]::WriteAllText($msgFile, ("$Message`n`n$trailer`n" + (($Trailers | ForEach-Object { "$_`n" }) -join "")), (New-Object Text.UTF8Encoding $false))
    git -C $dir commit -q -F $msgFile
    if ($LASTEXITCODE -ne 0) { Write-Host "FAIL: $r/commit"; exit 1 }

    # 4. rebase onto remote main, then push
    $auth = Get-GitAuthArgs
    git -C $dir @auth pull -q --rebase origin main
    if ($LASTEXITCODE -ne 0) { Write-Host "FAIL: $r/pull (rebase conflict? resolve in $dir)"; exit 1 }
    git -C $dir @auth push -q origin HEAD:main
    if ($LASTEXITCODE -ne 0) { Write-Host "FAIL: $r/push"; exit 1 }

    $shipped += "$r@$(git -C $dir rev-parse --short HEAD)"
    Write-Host "$r  pushed" -ForegroundColor Green
    if ($Tag) {
        git -C $dir tag -f $Tag
        git -C $dir @auth push -q -f origin "refs/tags/$Tag"
        if ($LASTEXITCODE -ne 0) { Write-Host "FAIL: $r/tag"; exit 1 }
    }
}

if ($DryRun) { Write-Host "DRY RUN"; exit 0 }
if ($shipped.Count -eq 0) { Write-Host "NOTHING TO SHIP"; exit 0 }
Write-Host ("SHIPPED: " + ($shipped -join ", "))
