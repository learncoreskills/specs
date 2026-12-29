param([int]$Port = 3000)
# Serve distrib-local in the background. Last line: SERVING: <url> | SERVE FAIL: <reason>
$url = "http://localhost:$Port/"
$logDir = Join-Path $env:TEMP 'lcs-local'
New-Item -ItemType Directory -Force -Path $logDir | Out-Null

function Test-Up {
    try {
        $r = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 3
        return ($r.StatusCode -eq 200)
    } catch { return $false }
}

if (Test-Up) {
    Write-Host "SERVING: http://localhost:$Port"
    exit 0
}

$serve = 'C:\Dev\learnCoreSkills\app\scripts\serve.ps1'
if (-not (Test-Path $serve)) {
    Write-Host 'SERVE FAIL: serve.ps1 not found'
    exit 1
}
if (-not (Test-Path 'C:\Dev\learnCoreSkills\distrib-local\index.html')) {
    Write-Host 'SERVE FAIL: distrib-local not built'
    exit 1
}

$p = Start-Process powershell -WindowStyle Hidden -ArgumentList '-NoProfile', '-File', $serve, '-Port', $Port -PassThru
Set-Content -Path (Join-Path $logDir 'serve.pid') -Value $p.Id

for ($i = 0; $i -lt 30; $i++) {
    Start-Sleep -Seconds 1
    if (Test-Up) {
        Write-Host "SERVING: http://localhost:$Port"
        exit 0
    }
    if ($p.HasExited) {
        Write-Host 'SERVE FAIL: serve.ps1 exited early'
        exit 1
    }
}
Write-Host 'SERVE FAIL: no 200 within 30s'
exit 1
