param([int]$Port = 3000)
# Stop the local server. Last line: STOPPED
$ErrorActionPreference = 'SilentlyContinue'
$pidFile = Join-Path $env:TEMP 'lcs-local\serve.pid'

function Stop-Tree([int]$id) {
    if ($id -le 0) { return }
    Get-CimInstance Win32_Process -Filter "ParentProcessId=$id" | ForEach-Object { Stop-Tree ([int]$_.ProcessId) }
    Stop-Process -Id $id -Force
}

if (Test-Path $pidFile) {
    $txt = (Get-Content $pidFile | Select-Object -First 1)
    $id = 0
    if ([int]::TryParse(('' + $txt).Trim(), [ref]$id)) { Stop-Tree $id }
    Remove-Item $pidFile -Force
}

$conns = Get-NetTCPConnection -LocalPort $Port -State Listen
foreach ($c in $conns) {
    if ($c.OwningProcess -gt 4) { Stop-Tree ([int]$c.OwningProcess) }
}

Write-Host 'STOPPED'
exit 0
