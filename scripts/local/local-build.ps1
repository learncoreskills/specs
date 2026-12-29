# Build the whole site into distrib-local (default) or into the given target (deploy uses distrib).
# Last line: BUILD OK | BUILD FAIL: <step>
param([string]$Target = 'C:\Dev\learnCoreSkills\distrib-local')
$ErrorActionPreference = 'Continue'
$root = 'C:\Dev\learnCoreSkills'
$dist = $Target
$logDir = Join-Path $env:TEMP 'lcs-local'
New-Item -ItemType Directory -Force -Path $logDir | Out-Null
$log = Join-Path $logDir 'build.log'
Write-Host "Log: $log"

$buildScript = Join-Path $root 'app\scripts\build.ps1'
if (-not (Test-Path $buildScript)) {
    Write-Host 'BUILD FAIL: build.ps1 not found'
    exit 1
}

Write-Host "    > powershell -File $buildScript -Target $dist" -ForegroundColor DarkGray
& powershell -NoProfile -File $buildScript -Target $dist 2>&1 | Tee-Object -FilePath $log | Where-Object { $_ -match '^\[\d\d:\d\d:\d\d\]' } | ForEach-Object { Write-Host "  $_" }
$code = $LASTEXITCODE
if ($code -ne 0) {
    $msg = ''
    if (Test-Path $log) {
        $last = Get-Content $log -Tail 40 | Where-Object { $_ -and $_.Trim() } | Select-Object -Last 1
        if ($last) { $msg = $last.Trim() }
    }
    if ($msg.Length -gt 100) { $msg = $msg.Substring(0, 100) }
    if (-not $msg) { $msg = "build.ps1 exit $code" }
    Write-Host "BUILD FAIL: $msg"
    exit 1
}

$required = @('index.html', '404.html', 'sitemap.xml', 'robots.txt', 'subjects\index.json', 'subjects\mathematics\manifest.json', 'blog\index.json')
foreach ($f in $required) {
    if (-not (Test-Path (Join-Path $dist $f))) {
        Write-Host "BUILD FAIL: missing $f"
        exit 1
    }
}
Write-Host 'BUILD OK'
exit 0
