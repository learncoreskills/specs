# Prepare the live site without blocking: run every step, build the whole site into distrib, check SEO/AdSense,
# then write an HTML report that says what would be published. Nothing is committed or pushed here: you decide
# from the report, then commit distrib yourself.
# Last line: DEPLOY REPORT: <path>   (exit 0 even when steps fail: the failures are listed in the report)
$ErrorActionPreference = 'Continue'
$root = 'C:\Dev\learnCoreSkills'
$scripts = Join-Path $root 'specs\scripts\local'
$dst = Join-Path $root 'distrib'
$dir = Join-Path $env:TEMP 'lcs-local'
New-Item -ItemType Directory -Force $dir | Out-Null
$log = Join-Path $dir 'deploy-local.log'
Set-Content -Path $log -Value "deploy-local $(Get-Date -Format s)"
$stepsFile = Join-Path $dir 'deploy-steps.json'

# One deploy at a time: a second run would overwrite the same logs and folders.
$lock = Join-Path $dir 'deploy.lock'
if (Test-Path $lock) {
    $otherPid = [int](Get-Content $lock -ErrorAction SilentlyContinue | Select-Object -First 1)
    if ($otherPid -and (Get-Process -Id $otherPid -ErrorAction SilentlyContinue)) {
        Write-Host "DEPLOY STOPPED: another deploy is already running (pid $otherPid). Wait for it to finish." -ForegroundColor Red
        exit 1
    }
}
Set-Content -Path $lock -Value $PID

$steps = New-Object System.Collections.ArrayList
function Say([string]$m, [ConsoleColor]$c = 'Gray') { Write-Host $m -ForegroundColor $c; Add-Content -Path $log -Value $m }
function Add-Step([string]$name, [string]$status, [string]$detail) {
    [void]$steps.Add([pscustomobject]@{ Name = $name; Status = $status; Detail = $detail })
    $color = if ($status -eq 'PASS') { 'Green' } elseif ($status -eq 'INFO') { 'Gray' } else { 'Red' }
    Say "    [$status] $name - $detail" $color
}
function Run-Script([string]$file, [string[]]$more = @()) {
    # Echoes the exact command, streams its output (indented) and keeps a copy in its own log file.
    $stepLog = Join-Path $dir ($file -replace '\.ps1$', '.step.log')
    Write-Host "    > powershell -File $(Join-Path $scripts $file) $($more -join ' ')" -ForegroundColor DarkGray
    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $scripts $file) @more 2>&1 | ForEach-Object { "$_" } |
        Tee-Object -FilePath $stepLog | ForEach-Object { Write-Host "    $_" }
    $script:lastCode = $LASTEXITCODE
    $lines = @(Get-Content -Path $stepLog -ErrorAction SilentlyContinue)
    $script:lastLine = ('' + ($lines | Where-Object { $_ -and $_.Trim() } | Select-Object -Last 1)).Trim()
    Add-Content -Path $log -Value "[$file] exit $script:lastCode, last line: $script:lastLine"
}

# 0. What distrib holds before this deploy (committed changes are the live site; uncommitted ones are shown in the report).
Say '==> 0  distrib before the deploy' Yellow
$before = @(& git -C $dst status --porcelain 2>$null | Where-Object { $_ })
Add-Step 'distrib-before' 'INFO' "$($before.Count) uncommitted change(s) already in distrib (listed in the report)"

# 1. Tests and coverage.
Say '==> 1  Test and coverage' Yellow
Run-Script 'test-all.ps1'
if ($script:lastLine -eq 'TEST OK') { Add-Step 'tests-coverage' 'PASS' 'lint, typecheck, tests and coverage passed' }
else { Add-Step 'tests-coverage' 'FAIL' "$script:lastLine (full log: $(Join-Path $dir 'test-all.log'))" }

# 2. Build the whole site straight into distrib.
Say '==> 2  Build the whole site into distrib (a few minutes)' Yellow
Run-Script 'local-build.ps1' @('-Target', $dst)
if ($script:lastLine -eq 'BUILD OK') { Add-Step 'build' 'PASS' 'site built into distrib' }
else { Add-Step 'build' 'FAIL' $script:lastLine }
if (Test-Path (Join-Path $dst 'CNAME')) { Add-Step 'custom-domain' 'PASS' 'CNAME present in distrib' }
else { Add-Step 'custom-domain' 'FAIL' 'distrib has no CNAME (custom domain would be lost on publish)' }

# 3. SEO and AdSense readiness on distrib.
Say '==> 3  SEO and AdSense readiness (on distrib)' Yellow
Run-Script 'seo-adsense-check.ps1' @('-Root', $dst)
if ($script:lastLine -eq 'SEO-ADSENSE READY') { Add-Step 'seo-adsense' 'PASS' 'readiness check passed (warnings are listed in the report)' }
else { Add-Step 'seo-adsense' 'FAIL' $script:lastLine }

# 4. Report. Everything above is recorded in the steps file; the report decides the verdict.
Say '==> 4  HTML report' Yellow
$steps | ConvertTo-Json -Depth 3 | Set-Content -Path $stepsFile -Encoding UTF8
Run-Script 'deploy-report.ps1' @('-StepsFile', $stepsFile)
$failed = @($steps | Where-Object { $_.Status -eq 'FAIL' }).Count
Say ''
if ($failed -eq 0) { Say 'All steps passed. Review the report, then commit distrib to publish.' Green }
else { Say "$failed step(s) failed. The report lists them; you decide whether to publish anyway." Yellow }
Say "Commit command (only after you review): git -C $dst add -A ; git -C $dst commit -m `"deploy: local build`" ; git -C $dst push origin main" DarkGray
Remove-Item -Path $lock -ErrorAction SilentlyContinue
exit 0
