# Work queue for the activity sweep (skill: activity-sweep).
# Lists every primary activity of the mathematics catalogue (math/catalogue), minus those already in the tracker.
# Usage:
#   scripts/activity-sweep.ps1 -Next [N] [-Grade K|G1..G6]   # next N unreviewed activities (default 1)
#   scripts/activity-sweep.ps1 -Status                        # counts per decision + remaining
#   scripts/activity-sweep.ps1 -Spec                          # decided rows still without a spec task
param([int]$Next = 0, [string]$Grade = "", [switch]$Status, [switch]$Spec)

$mathRoot = Resolve-Path (Join-Path $PSScriptRoot "..\..\subjects\mathematics")
$tracker  = Join-Path $PSScriptRoot "..\docs\activity-sweep\tracker.md"
$order    = @("K", "G1", "G2", "G3", "G4", "G5", "G6")

# Tracker rows: | pluginId | grade | refs | coverage | ux | decision | spec | date |
$rows = @()
if (Test-Path $tracker) {
  foreach ($l in Get-Content $tracker) {
    if ($l -match '^\|\s*`([^`]+)`\s*\|') {
      $c = ($l.Trim('|') -split '\|') | ForEach-Object { $_.Trim() }
      $rows += [pscustomobject]@{ Id = $c[0].Trim('`'); Grade = $c[1]; Refs = $c[2]; Decision = $c[5]; Spec = $c[6] }
    }
  }
}

if ($Status) {
  $rows | Group-Object Decision | ForEach-Object { Write-Output "$($_.Name): $($_.Count)" }
}
if ($Spec) {
  $todo = $rows | Where-Object { $_.Decision -match '^(TWEAK|REDESIGN|ADD)' -and ($_.Spec -eq '' -or $_.Spec -eq '-') }
  $todo | ForEach-Object { Write-Output "todo-spec: $($_.Id) [$($_.Decision)] $($_.Refs)" }
  Write-Output "$(@($todo).Count) decided rows without a spec task"
}

$seen = @{}; $rows | ForEach-Object { $seen[$_.Id] = $true }
$all = foreach ($g in $order) {
  if ($Grade -and $g -ne $Grade) { continue }
  $f = Join-Path $mathRoot "catalogue\$g.json"
  if (-not (Test-Path $f)) { continue }
  $cat = Get-Content $f -Raw -Encoding UTF8 | ConvertFrom-Json
  foreach ($s in $cat.skills) {
    foreach ($a in $s.activities) {
      if ($a.role -ne "primary") { continue }
      [pscustomobject]@{ Id = $a.activity; Grade = $g; Comp = $s.id; Src = "catalogue/$g.json ($($s.id))" }
    }
  }
}
$todo = @($all | Where-Object { -not $seen[$_.Id] })

if ($Next -gt 0) {
  $todo | Select-Object -First $Next | ForEach-Object {
    Write-Output "activity: $($_.Id) | grade: $($_.Grade) | competency: $($_.Comp) | source: $($_.Src)"
  }
}
Write-Output "queue: $($todo.Count) unreviewed of $(@($all).Count) activities"
