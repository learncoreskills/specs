# Build the whole site into distrib-local, then host it on localhost:3000.
# Shows each phase so the terminal says what is happening. Last line: LOCAL SITE READY | RUN LOCAL FAIL: <step>
$ErrorActionPreference = 'Continue'
$port = 3000
$url = "http://localhost:$port/"
$here = $PSScriptRoot

function Write-Phase {
    param([string]$Msg, [ConsoleColor]$C = 'Cyan')
    Write-Host ''
    Write-Host "==> $Msg" -ForegroundColor $C
}

Write-Host 'Learn Core Skills: run locally' -ForegroundColor White
Write-Host "Target: distrib-local -> $url"

Write-Phase '1/2  Building apps, mathematics, blog and docs into distrib-local (takes a few minutes)' 'Yellow'
& powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $here 'local-build.ps1')
if ($LASTEXITCODE -ne 0) {
    Write-Host ''
    Write-Host 'RUN LOCAL FAIL: build (see the lines above; full log in %TEMP%\lcs-local\build.log)' -ForegroundColor Red
    exit 1
}
Write-Host '    build finished' -ForegroundColor Green

Write-Phase "2/2  Hosting distrib-local on port $port" 'Yellow'
& powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $here 'local-serve.ps1') -Port $port
if ($LASTEXITCODE -ne 0) {
    Write-Host ''
    Write-Host "RUN LOCAL FAIL: host (port $port may be in use; try the stop task first)" -ForegroundColor Red
    exit 1
}

Write-Host ''
Write-Host '--------------------------------------------------------------' -ForegroundColor Green
Write-Host "  Site is live at:  $url" -ForegroundColor Green
Write-Host '  It keeps running after this task ends.' -ForegroundColor Green
Write-Host "  Stop it with the task '1b Stop local server'." -ForegroundColor Green
Write-Host '--------------------------------------------------------------' -ForegroundColor Green
Write-Host 'LOCAL SITE READY'
exit 0
