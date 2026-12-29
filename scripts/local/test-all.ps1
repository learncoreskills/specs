# Full app gate (lint, typecheck, test, coverage). Streams progress to the console.
# Last line: TEST OK or TEST FAIL: <step>
$ErrorActionPreference = 'Continue'
$dir = Join-Path $env:TEMP 'lcs-local'
New-Item -ItemType Directory -Force $dir | Out-Null
$log = Join-Path $dir 'test-all.log'
$validate = 'C:\Dev\learnCoreSkills\specs\scripts\validate.ps1'

Write-Host '[test] running lint, typecheck, test and coverage for app (coverage takes a few minutes)' -ForegroundColor Yellow
& powershell -NoProfile -ExecutionPolicy Bypass -File $validate -Repo app 2>&1 | ForEach-Object { "$_" } | Tee-Object -FilePath $log | ForEach-Object { Write-Host "    $_" }
$code = $LASTEXITCODE

$last = (Get-Content -Path $log -ErrorAction SilentlyContinue | Where-Object { $_ -and $_.Trim() } | Select-Object -Last 1)
$last = ('' + $last).Trim()
if ($code -eq 0 -and $last -match 'ALL PASS') {
    Write-Host 'TEST OK'
    exit 0
}
$step = $last
if ($step -match '^FAIL:\s*(.+)$') { $step = $Matches[1] }
if (-not $step) { $step = 'validate did not finish (see ' + $log + ')' }
Write-Host "TEST FAIL: $step"
if ($code -eq 0) { $code = 1 }
exit $code
