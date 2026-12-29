# Picks one random primary activity from the mathematics catalogue (math/catalogue).
# Usage: scripts/pick-activity.ps1 [-Grade K|G1..G6] [-Seed N]
# Prints: activity id, level, catalogue source and activity folder, for briefing the review agents.
param([string]$Grade = "", [int]$Seed = -1)

$mathRoot = Resolve-Path (Join-Path $PSScriptRoot "..\..\subjects\mathematics")
$all = foreach ($g in @("K", "G1", "G2", "G3", "G4", "G5", "G6")) {
  if ($Grade -and $g -ne $Grade) { continue }
  $f = Join-Path $mathRoot "catalogue\$g.json"
  if (-not (Test-Path $f)) { continue }
  $cat = Get-Content $f -Raw -Encoding UTF8 | ConvertFrom-Json
  foreach ($s in $cat.skills) {
    foreach ($a in $s.activities) {
      if ($a.role -ne "primary") { continue }
      [pscustomobject]@{ Id = $a.activity; Level = $g; Skill = $s.id }
    }
  }
}

if (-not $all) { Write-Output "FAIL: no activities found"; exit 1 }
$rng = if ($Seed -ge 0) { New-Object System.Random $Seed } else { New-Object System.Random }
$pick = @($all)[$rng.Next(@($all).Count)]
Write-Output "activity: $($pick.Id)"
Write-Output "level:    $($pick.Level)"
Write-Output "source:   catalogue/$($pick.Level).json ($($pick.Skill))"
$folder = Get-Item (Join-Path $mathRoot "islands\*\activities\$($pick.Id)") -ErrorAction SilentlyContinue
Write-Output "folder:   $(if ($folder) { $folder.FullName.Substring("$mathRoot".Length + 1).Replace('\', '/') } else { 'none' })"
Write-Output "pool:     $(@($all).Count) activities"
