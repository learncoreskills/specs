# Cheap triage for the activity sweep: for every activity NOT yet in the tracker, extract its format (activity.json),
# tier count and catalogue source, and cut the queue into groups of N consecutive activities
# (the catalogue lists skills by topic, so neighbours are related). One agent audits one group.
# Usage: scripts/activity-sweep-triage.ps1 [-GroupSize 6] [-Grade G3] [-Json]
# Output: lines "group <k>: <id>|<template>|<items>|<file:line>; ..." and a summary.
param([int]$GroupSize = 6, [string]$Grade = "", [switch]$Json)

$mathRoot = Resolve-Path (Join-Path $PSScriptRoot "..\..\subjects\mathematics")
$tracker  = Join-Path $PSScriptRoot "..\docs\activity-sweep\tracker.md"
$seen = @{}
if (Test-Path $tracker) {
  foreach ($l in Get-Content $tracker) { if ($l -match '^\|\s*`([^`]+)`\s*\|') { $seen[$Matches[1]] = $true } }
}

$rows = @()
foreach ($g in @("K", "G1", "G2", "G3", "G4", "G5", "G6")) {
  if ($Grade -and $g -ne $Grade) { continue }
  $f = Join-Path $mathRoot "catalogue\$g.json"
  if (-not (Test-Path $f)) { continue }
  $cat = Get-Content $f -Raw -Encoding UTF8 | ConvertFrom-Json
  foreach ($s in $cat.skills) {
    foreach ($a in $s.activities) {
      if ($a.role -ne "primary" -or $seen[$a.activity]) { continue }
      $aj = Join-Path $mathRoot "islands\*\activities\$($a.activity)\activity.json"
      $meta = if (Test-Path $aj) { Get-Content $aj -Raw -Encoding UTF8 | ConvertFrom-Json } else { $null }
      $rows += [pscustomobject]@{
        Id = $a.activity; Grade = $g; Template = $(if ($meta) { $meta.format } else { "?" })
        Items = $(if ($meta) { @($meta.tiers).Count } else { 0 }); Src = "catalogue/$g.json ($($s.id))"
      }
    }
  }
}

if ($Json) { $rows | ConvertTo-Json -Compress; exit 0 }

$k = 0
for ($i = 0; $i -lt $rows.Count; $i += $GroupSize) {
  $k++
  $chunk = $rows[$i..([Math]::Min($i + $GroupSize, $rows.Count) - 1)] | Where-Object { $_.Grade -eq $rows[$i].Grade }
  $parts = $chunk | ForEach-Object { "$($_.Id)|$($_.Template)|tiers=$($_.Items)|$($_.Src)" }
  Write-Output "group $k [$($rows[$i].Grade)]: $($parts -join '; ')"
}
Write-Output "unreviewed: $($rows.Count) activities; single-tier: $(@($rows | Where-Object { $_.Items -le 1 }).Count); groups: $k"
