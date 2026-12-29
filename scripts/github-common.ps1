# Shared GitHub helpers for ship.ps1 and ci-status.ps1. Dot-source it; don't run it.
#
# The token is read from $env:LCS_GITHUB_PAT, or from a file OUTSIDE every repo:
#   %USERPROFILE%\.lcs\github-pat.txt   (one line: the token). Never commit it.
# Token scopes (fine-grained): Contents read+write, Actions read, on learncoreskills/{specs,app,blog,mathematics}.

$Owner = "learncoreskills"
$Root = Split-Path (Split-Path $PSScriptRoot)
if ($env:LCS_ROOT) { $Root = $env:LCS_ROOT }   # alternative root, e.g. a worktree that mirrors the repo layout
$RepoPaths = @{
    specs       = Join-Path $Root "specs"
    app         = Join-Path $Root "app"
    blog        = Join-Path $Root "blog"
    mathematics = Join-Path $Root "subjects\mathematics"
}
$PatFile = Join-Path $env:USERPROFILE ".lcs\github-pat.txt"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

function Get-LcsPat {
    if ($env:LCS_GITHUB_PAT) { return $env:LCS_GITHUB_PAT.Trim() }
    if (Test-Path $PatFile) { return (Get-Content $PatFile -Raw).Trim() }
    return $null
}

# git -c args that authenticate pushes/pulls over HTTPS without writing the token into any remote URL or config.
function Get-GitAuthArgs {
    $pat = Get-LcsPat
    if (-not $pat) { return @() }
    $b64 = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes("x-access-token:$pat"))
    return @("-c", "http.https://github.com/.extraheader=AUTHORIZATION: basic $b64")
}

function Get-GhHeaders {
    $headers = @{ Accept = "application/vnd.github+json"; "X-GitHub-Api-Version" = "2022-11-28" }
    $pat = Get-LcsPat
    if ($pat) { $headers.Authorization = "Bearer $pat" }
    return $headers
}

function Invoke-GhApi([string]$Path) {
    Invoke-RestMethod -Uri "https://api.github.com$Path" -Headers (Get-GhHeaders)
}
