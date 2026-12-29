<#
.SYNOPSIS
  Cheap checks to run BEFORE ship.ps1 / a deploy, so a long validate is not wasted on a push that will fail.
.DESCRIPTION
  1. git is on PATH.
  2. The GitHub token (env LCS_GITHUB_PAT or %USERPROFILE%\.lcs\github-pat.txt) exists and is accepted by GitHub
     for each repo (read access via the API). The token is never printed.
  3. No stray build output is waiting to be committed (e.g. scripts/local/DevlearnCoreSkillsdistrib, created when
     a Windows path loses its backslashes in bash).
  4. Optional -Build: runs ../app/scripts/build.ps1 into distrib-local and checks index.html exists.
  Last line: PREFLIGHT OK | PREFLIGHT FAIL: <reason>
.EXAMPLE
  .\preflight.ps1
  .\preflight.ps1 -Build
#>
param([switch]$Build)

. (Join-Path $PSScriptRoot "github-common.ps1")

function Fail([string]$why) { Write-Host "PREFLIGHT FAIL: $why"; exit 1 }

if (-not (Get-Command git -ErrorAction SilentlyContinue)) { Fail "git not on PATH" }

if (-not (Get-LcsPat)) {
    Fail "no GitHub token. Create a fine-grained token (Contents: read+write, Actions: read, on learncoreskills/specs, app, blog, mathematics), save it as one line in $PatFile"
}
foreach ($r in @("specs", "app", "blog", "mathematics")) {
    try {
        Invoke-GhApi "/repos/$Owner/$r" | Out-Null
    } catch {
        $code = [int]$_.Exception.Response.StatusCode
        if ($code -eq 401) { Fail "GitHub rejected the token (expired or revoked). Create a new one and replace $PatFile" }
        if ($code -eq 404) { Fail "token cannot see $Owner/$r (repository missing from the token's list?)" }
        Fail "GitHub API error $code on $r"
    }
}
Write-Host "token ok for specs, app, blog, mathematics"

# Stray generated folders: untracked directories under scripts/local that are not scripts.
$stray = @(git -C (Join-Path $Root "specs") status --porcelain --untracked-files=all |
    Where-Object { $_ -match '^\?\? scripts/local/[^/]+/' })
if ($stray.Count -gt 0) { Fail "untracked generated files under specs/scripts/local ($($stray.Count)); add to .gitignore or delete: $($stray[0])" }

if ($Build) {
    $target = Join-Path $Root "distrib-local"
    & powershell -NoProfile -File (Join-Path $Root "app\scripts\build.ps1") -Target $target
    if ($LASTEXITCODE -ne 0) { Fail "site build failed" }
    if (-not (Test-Path (Join-Path $target "index.html"))) { Fail "build produced no index.html in $target" }
    Write-Host "build ok -> $target"
}

Write-Host "PREFLIGHT OK"
