<#
.SYNOPSIS
  Show the GitHub Actions run for each repo's current HEAD; on failure, save the failing steps' logs.
.DESCRIPTION
  Matches runs on main to the local HEAD. -Wait polls every 20s until those runs complete
  (gives up on a repo after 3 min with no run for HEAD, or after -TimeoutMinutes).
  Failing step logs go to %TEMP%\lcs-ci\<repo>-<runid>\failed-steps.txt (last -TailLines lines per step).
  Exit: 0 = green, 1 = failure, 2 = still running / timed out.
  Last line: CI GREEN | CI FAIL: <repo> run <id> -> <report path> | CI RUNNING
.EXAMPLE
  .\ci-status.ps1 -Wait
  .\ci-status.ps1 -Repo app
#>
param(
    [ValidateSet("all", "specs", "app", "blog", "mathematics")][string]$Repo = "all",
    [switch]$Wait,
    [int]$TimeoutMinutes = 30,
    [int]$TailLines = 60
)

. (Join-Path $PSScriptRoot "github-common.ps1")

$repos = if ($Repo -eq "all") { $RepoPaths.Keys | Sort-Object } else { @($Repo) }
$deadline = (Get-Date).AddMinutes($TimeoutMinutes)
$start = Get-Date

# Latest run on main whose head matches the local HEAD of $r ($null if none yet).
function Get-HeadRun([string]$r) {
    $head = (git -C $RepoPaths[$r] rev-parse HEAD).Trim()
    try {
        $resp = Invoke-GhApi "/repos/$Owner/$r/actions/runs?branch=main&per_page=30"
    } catch {
        return @{ none = "API error ($($_.Exception.Response.StatusCode.value__)) - token missing or lacks Actions read?"; apiError = $true }
    }
    if ($resp.total_count -eq 0) { return @{ none = "no CI runs" } }
    $match = $resp.workflow_runs | Where-Object { $_.head_sha -eq $head } | Select-Object -First 1
    if (-not $match) { return @{ none = "no run for HEAD $($head.Substring(0,7)) yet" } }
    return $match
}

function Save-FailedSteps($r, $run) {
    $outDir = Join-Path $env:TEMP "lcs-ci\$r-$($run.id)"
    New-Item -ItemType Directory -Force $outDir | Out-Null
    $report = New-Object Collections.Generic.List[string]
    $jobs = (Invoke-GhApi "/repos/$Owner/$r/actions/runs/$($run.id)/jobs?filter=latest").jobs
    foreach ($job in ($jobs | Where-Object { $_.conclusion -eq "failure" })) {
        $zip = Join-Path $outDir "job-$($job.id).log"
        $url = "https://api.github.com/repos/$Owner/$r/actions/jobs/$($job.id)/logs"
        # Logs answer with a redirect to a signed blob URL; follow it by hand so the token never reaches that host.
        $req = [Net.HttpWebRequest]::Create($url)
        $req.UserAgent = "lcs-ci"
        $req.Accept = "application/vnd.github+json"
        $req.Headers.Add("Authorization", "Bearer $(Get-LcsPat)")
        $req.AllowAutoRedirect = $false
        try { $resp = $req.GetResponse() } catch [Net.WebException] { $resp = $_.Exception.Response }
        if ([int]$resp.StatusCode -ge 300 -and [int]$resp.StatusCode -lt 400) {
            $loc = $resp.Headers["Location"]
            $resp.Close()
            $resp = ([Net.HttpWebRequest]::Create($loc)).GetResponse()
        }
        $fs = [IO.File]::Create($zip)
        $resp.GetResponseStream().CopyTo($fs)
        $fs.Close()
        $resp.Close()
        # The job log is one text file; each step starts at a "##[group]<name>" line.
        $lines = @(Get-Content $zip)
        $report.Add("## Job: $($job.name)")
        foreach ($step in ($job.steps | Where-Object { $_.conclusion -eq "failure" })) {
            $report.Add("")
            $report.Add("### Step $($step.number): $($step.name)")
            $starts = @(0..($lines.Count - 1) | Where-Object { $lines[$_] -match '##\[group\]' })
            $idx = $starts | Where-Object { $lines[$_] -match [regex]::Escape("##[group]") -and $lines[$_].Contains($step.name) } | Select-Object -First 1
            if ($null -eq $idx) { $idx = $starts | Select-Object -Last 1 }
            $end = ($starts | Where-Object { $_ -gt $idx } | Select-Object -First 1)
            if ($null -eq $end) { $end = $lines.Count }
            $body = $lines[$idx..($end - 1)]
            $body | Select-Object -Last $TailLines | ForEach-Object { $report.Add($_) }
        }
        $report.Add("")
    }
    $path = Join-Path $outDir "failed-steps.txt"
    [IO.File]::WriteAllLines($path, $report, (New-Object Text.UTF8Encoding $false))
    return $path
}

# Poll
$state = @{}
do {
    $pending = $false
    foreach ($r in $repos) {
        if ($state[$r] -and $state[$r].status -eq "completed") { continue }
        $run = Get-HeadRun $r
        if ($run.none) {
            $state[$r] = $run
            # give a freshly pushed HEAD a few minutes to trigger a run, then stop waiting for this repo
            if ((Get-Date) - $start -lt [TimeSpan]::FromMinutes(3) -and $Wait) { $pending = $true }
            continue
        }
        $state[$r] = $run
        if ($run.status -ne "completed") { $pending = $true }
    }
    if ($Wait -and $pending -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 20 } else { break }
} while ($true)

# Report
$failures = @()
$running = $false
$unknown = @()
$apiError = $false
foreach ($r in $repos) {
    $run = $state[$r]
    if ($run.none) {
        Write-Host "$r  $($run.none)"
        if ($run.apiError) { $apiError = $true }
        if ($run.none -ne "no CI runs") { $unknown += $r }
        continue
    }
    if ($run.status -ne "completed") { Write-Host "$r  RUNNING  $($run.html_url)"; $running = $true; continue }
    if ($run.conclusion -eq "success") { Write-Host "$r  OK" -ForegroundColor Green; continue }
    Write-Host "$r  $($run.conclusion.ToUpper())  $($run.html_url)" -ForegroundColor Red
    $path = Save-FailedSteps $r $run
    Write-Host "       steps: $path"
    $failures += "$r run $($run.id) -> $path"
}

if ($failures.Count -gt 0) { Write-Host ("CI FAIL: " + ($failures -join " | ")); exit 1 }
if ($apiError) { Write-Host "CI UNKNOWN: GitHub API error (check %USERPROFILE%\.lcs\github-pat.txt)"; exit 3 }
if ($unknown.Count -gt 0) { Write-Host ("CI UNKNOWN: no run for HEAD in " + ($unknown -join ", ")); exit 2 }
if ($running -or ($Wait -and (Get-Date) -ge $deadline)) { Write-Host "CI RUNNING"; exit 2 }
Write-Host "CI GREEN"
exit 0
