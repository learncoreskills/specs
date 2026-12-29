param([string]$Root = 'C:\Dev\learnCoreSkills\distrib-local')
# Static SEO/AdSense checks on built files. Last line: SEO-ADSENSE READY | NOT READY: <n> failures
$ErrorActionPreference = 'Stop'
$pubId = 'ca-pub-2503112416832365'
$logDir = Join-Path $env:TEMP 'lcs-local'
New-Item -ItemType Directory -Force -Path $logDir | Out-Null
$reportPath = Join-Path $logDir 'seo-adsense-report.txt'

if (-not (Test-Path $Root)) {
    Write-Host "Root not found: $Root"
    Write-Host 'NOT READY: 1 failures'
    exit 1
}
$Root = (Resolve-Path $Root).Path.TrimEnd('\')

$results = New-Object System.Collections.Generic.List[object]
function Add-R([string]$level, [string]$check, [string]$msg) {
    $results.Add([pscustomobject]@{ Level = $level; Check = $check; Message = $msg })
}
function Read-Html([string]$path) { return [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8) }
function Get-Words([string]$html) {
    $t = [regex]::Replace($html, '(?is)<script\b.*?</script>', ' ')
    $t = [regex]::Replace($t, '(?is)<style\b.*?</style>', ' ')
    $t = [regex]::Replace($t, '(?is)<noscript\b.*?</noscript>', ' ')
    $t = [regex]::Replace($t, '(?s)<[^>]+>', ' ')
    return @($t -split '\s+' | Where-Object { $_ }).Count
}
function Rel([string]$p) { return $p.Substring($Root.Length).TrimStart('\') }

# a. required files
foreach ($f in @('index.html', '404.html', 'robots.txt', 'sitemap.xml', 'ads.txt', 'llms.txt', '.nojekyll')) {
    if (Test-Path (Join-Path $Root $f)) { Add-R 'PASS' 'a.files' "$f exists" }
    else { Add-R 'FAIL' 'a.files' "$f missing" }
}

# b. AdSense id
$adsPath = Join-Path $Root 'ads.txt'
if ((Test-Path $adsPath) -and ((Get-Content $adsPath -Raw) -match [regex]::Escape($pubId.Substring(3)))) { Add-R 'PASS' 'b.ads' 'ads.txt has publisher id (pub- form)' }
else { Add-R 'FAIL' 'b.ads' 'ads.txt lacks publisher id' }
$idxPath = Join-Path $Root 'index.html'
if (Test-Path $idxPath) {
    $ih = Read-Html $idxPath
    $okMeta = $false
    foreach ($m in [regex]::Matches($ih, '(?is)<meta\b[^>]*>')) {
        if ($m.Value -match '(?i)name\s*=\s*["'']google-adsense-account["'']' -and $m.Value -match [regex]::Escape($pubId)) { $okMeta = $true }
    }
    if ($okMeta) { Add-R 'PASS' 'b.ads' 'index.html has google-adsense-account meta' }
    else { Add-R 'FAIL' 'b.ads' 'index.html lacks google-adsense-account meta with id' }
}

# c. legal/info pages
foreach ($x in @('about', 'contact', 'privacy', 'terms', 'parent')) {
    foreach ($l in @('en', 'fr')) {
        $p = Join-Path $Root "$l\$x\index.html"
        if (-not (Test-Path $p)) { Add-R 'FAIL' 'c.info' "$l/$x/index.html missing"; continue }
        $w = Get-Words (Read-Html $p)
        if ($w -ge 300) { Add-R 'PASS' 'c.info' "$l/$x $w words" }
        else { Add-R 'FAIL' 'c.info' "$l/$x only $w words (need 300)" }
    }
}

# d. per-page checks
$pages = @()
foreach ($l in @('en', 'fr')) {
    $d = Join-Path $Root $l
    if (Test-Path $d) { $pages += Get-ChildItem -Path $d -Recurse -Filter '*.html' -File }
}
$titles = @{}
$pageUrls = New-Object System.Collections.Generic.List[string]
$pageWarn = 0; $pageFail = 0
$report = New-Object System.Collections.Generic.List[string]
foreach ($pg in $pages) {
    $rel = Rel $pg.FullName
    $lang = $rel.Substring(0, 2)
    $html = Read-Html $pg.FullName
    $issues = New-Object System.Collections.Generic.List[string]
    $fail = $false

    $tm = [regex]::Matches($html, '(?is)<title\b[^>]*>(.*?)</title>')
    if ($tm.Count -eq 0) { $issues.Add('FAIL no <title>'); $fail = $true }
    else {
        if ($tm.Count -gt 1) { $issues.Add('WARN multiple <title>') }
        $tt = $tm[0].Groups[1].Value.Trim()
        if (-not $tt) { $issues.Add('FAIL empty <title>'); $fail = $true }
        else {
            if (-not $titles.ContainsKey($tt)) { $titles[$tt] = New-Object System.Collections.Generic.List[string] }
            $titles[$tt].Add($rel)
        }
    }
    $lm = [regex]::Match($html, '(?is)<html\b[^>]*\blang\s*=\s*["'']?([A-Za-z-]+)')
    if (-not $lm.Success) { $issues.Add('FAIL no html lang'); $fail = $true }
    else {
        $lv = $lm.Groups[1].Value.ToLower()
        if ($lv -ne $lang) { $issues.Add("FAIL html lang=$lv, folder=$lang"); $fail = $true }
    }
    $dm = [regex]::Match($html, '(?is)<meta\b(?=[^>]*name\s*=\s*["'']description["''])[^>]*content\s*=\s*"([^"]*)"')
    if (-not $dm.Success) { $dm = [regex]::Match($html, '(?is)<meta\b(?=[^>]*name\s*=\s*["'']description["''])[^>]*content\s*=\s*''([^'']*)''') }
    if (-not $dm.Success) { $dm = [regex]::Match($html, '(?is)<meta\b[^>]*content\s*=\s*"([^"]*)"[^>]*name\s*=\s*["'']description["'']') }
    if (-not $dm.Success) { $issues.Add('WARN no meta description') }
    else {
        $n = $dm.Groups[1].Value.Trim().Length
        if ($n -lt 50 -or $n -gt 300) { $issues.Add("WARN description length $n") }
    }
    if ($html -notmatch '(?is)<link\b[^>]*rel\s*=\s*["'']canonical["'']') { $issues.Add('FAIL no canonical'); $fail = $true }
    $hasEn = $html -match '(?is)<link\b[^>]*hreflang\s*=\s*["'']en'
    $hasFr = $html -match '(?is)<link\b[^>]*hreflang\s*=\s*["'']fr'
    if (-not ($hasEn -and $hasFr)) { $issues.Add('WARN hreflang en/fr incomplete') }
    $h1 = [regex]::Matches($html, '(?is)<h1\b').Count
    if ($h1 -ne 1) { $issues.Add("WARN h1 count $h1") }
    $w = Get-Words $html
    if ($w -lt 150) { $issues.Add("WARN only $w words") }

    $urlPath = '/' + ($rel -replace '\\', '/')
    $urlPath = $urlPath -replace 'index\.html$', ''
    $pageUrls.Add($urlPath)

    if ($issues.Count -eq 0) { $report.Add("PASS $rel") }
    else {
        $report.Add("$rel :: " + ($issues -join '; '))
        if ($fail) { $pageFail++ } else { $pageWarn++ }
    }
}
$pagesChecked = $pages.Count
Add-R 'PASS' 'd.pages' "$($pagesChecked - $pageWarn - $pageFail) pages clean"
if ($pageWarn -gt 0) { Add-R 'WARN' 'd.pages' "$pageWarn pages with warnings (see report)" }
if ($pageFail -gt 0) { Add-R 'FAIL' 'd.pages' "$pageFail pages with failures (see report)" }

# e. duplicate titles
$dups = @($titles.GetEnumerator() | Where-Object { $_.Value.Count -gt 1 })
if ($dups.Count -gt 0) {
    $ex = ($dups | Select-Object -First 10 | ForEach-Object { '"' + $_.Key + '" x' + $_.Value.Count }) -join ' | '
    Add-R 'WARN' 'e.titles' "$($dups.Count) duplicate titles. e.g. $ex"
    $report.Add('--- duplicate titles ---')
    foreach ($d in $dups) { $report.Add('"' + $d.Key + '": ' + ($d.Value -join ', ')) }
} else { Add-R 'PASS' 'e.titles' 'no duplicate titles' }

# f. sitemap coverage
$smPath = Join-Path $Root 'sitemap.xml'
if (Test-Path $smPath) {
    $sm = [System.IO.File]::ReadAllText($smPath, [System.Text.Encoding]::UTF8)
    $locs = New-Object 'System.Collections.Generic.HashSet[string]'
    foreach ($m in [regex]::Matches($sm, '(?is)<loc>\s*(.*?)\s*</loc>')) {
        $v = $m.Groups[1].Value
        $v = $v -replace '^https?://[^/]+', ''
        if (-not $v.EndsWith('/') -and -not $v.Contains('.')) { $v = $v + '/' }
        [void]$locs.Add($v)
    }
    $missing = @($pageUrls | Where-Object { -not $locs.Contains($_) })
    if ($missing.Count -gt 0) {
        Add-R 'WARN' 'f.sitemap' "$($missing.Count) of $($pageUrls.Count) pages not in sitemap"
        $report.Add('--- not in sitemap ---')
        foreach ($m in $missing) { $report.Add($m) }
    } else { Add-R 'PASS' 'f.sitemap' 'all en/fr pages in sitemap' }
}

# g. broken internal links
$linkSet = New-Object 'System.Collections.Generic.HashSet[string]'
foreach ($f in Get-ChildItem -Path $Root -Recurse -Filter '*.html' -File) {
    $h = Read-Html $f.FullName
    foreach ($m in [regex]::Matches($h, '(?i)\bhref\s*=\s*["'']([^"'']+)["'']')) {
        $v = $m.Groups[1].Value.Trim()
        if (-not $v.StartsWith('/') -or $v.StartsWith('//')) { continue }
        $v = ($v -split '[#?]')[0]
        if ($v.Length -le 1) { continue }
        [void]$linkSet.Add($v)
    }
}
$broken = New-Object System.Collections.Generic.List[string]
foreach ($lk in $linkSet) {
    $rp = $lk.TrimStart('/') -replace '/', '\'
    try { $full = Join-Path $Root $rp } catch { $broken.Add($lk); continue }
    if (Test-Path -LiteralPath $full -PathType Leaf) { continue }
    if (Test-Path -LiteralPath (Join-Path $full 'index.html') -PathType Leaf) { continue }
    $broken.Add($lk)
}
if ($broken.Count -gt 0) {
    Add-R 'FAIL' 'g.links' "$($broken.Count) broken internal links (of $($linkSet.Count) unique)"
    $report.Add('--- broken links (first 20) ---')
    foreach ($b in ($broken | Select-Object -First 20)) { $report.Add($b) }
} else { Add-R 'PASS' 'g.links' "$($linkSet.Count) unique internal links OK" }

# h. blog
$bi = Join-Path $Root 'blog\index.json'
if (Test-Path $bi) {
    try {
        $j = (Get-Content $bi -Raw -Encoding UTF8) | ConvertFrom-Json
        $posts = @($j)
        if ($j.PSObject.Properties.Name -contains 'entries') { $posts = @($j.entries) } elseif ($j.PSObject.Properties.Name -contains 'posts') { $posts = @($j.posts) }
        if ($posts.Count -lt 10) { Add-R 'FAIL' 'h.blog' "only $($posts.Count) posts (need 10)" }
        else { Add-R 'PASS' 'h.blog' "$($posts.Count) posts in index" }
    } catch { Add-R 'FAIL' 'h.blog' 'blog/index.json does not parse' }
} else { Add-R 'FAIL' 'h.blog' 'blog/index.json missing' }
$thinBlog = 0; $blogPages = 0
$blogDir = Join-Path $Root 'blog'
if (Test-Path $blogDir) {
    foreach ($d in Get-ChildItem -Path $blogDir -Directory) {
        $p = Join-Path $d.FullName 'index.html'
        if (Test-Path $p) {
            $blogPages++
            $w = Get-Words (Read-Html $p)
            if ($w -lt 300) { $thinBlog++; $report.Add("blog/$($d.Name) only $w words") }
        }
    }
}
if ($blogPages -gt 0) {
    if ($thinBlog -gt 0) { Add-R 'WARN' 'h.blog' "$thinBlog of $blogPages blog pages under 300 words" }
    else { Add-R 'PASS' 'h.blog' "$blogPages blog pages have 300+ words" }
}

# i. thin pages
$tp = Join-Path $Root 'thin-pages.json'
if (Test-Path $tp) {
    try {
        $t = (Get-Content $tp -Raw -Encoding UTF8) | ConvertFrom-Json
        $cnt = @($t).Count
        if ($cnt -eq 1 -and $t.PSObject.Properties.Count -gt 0 -and -not ($t -is [array])) { $cnt = @($t.PSObject.Properties).Count }
        Add-R 'WARN' 'i.thin' "thin-pages.json has $cnt entries (informational)"
    } catch { Add-R 'WARN' 'i.thin' 'thin-pages.json does not parse' }
}

# summary
$pass = @($results | Where-Object { $_.Level -eq 'PASS' }).Count
$warn = @($results | Where-Object { $_.Level -eq 'WARN' }).Count
$failN = @($results | Where-Object { $_.Level -eq 'FAIL' }).Count
$out = New-Object System.Collections.Generic.List[string]
$out.Add("SEO/AdSense report - $(Get-Date -Format s) - root $Root")
$out.Add("Pages checked: $pagesChecked  PASS: $pass  WARN: $warn  FAIL: $failN")
$out.Add('')
foreach ($r in $results) { $out.Add(('{0,-5} {1,-9} {2}' -f $r.Level, $r.Check, $r.Message)) }
$out.Add('')
$out.Add('=== per-page detail ===')
foreach ($r in $report) { $out.Add($r) }
[System.IO.File]::WriteAllLines($reportPath, $out, (New-Object System.Text.UTF8Encoding($false)))

$results | Where-Object { $_.Level -ne 'PASS' -or $_.Check -in @('a.files') } |
    Where-Object { $_.Level -ne 'PASS' } |
    ForEach-Object { Write-Host ('{0,-5} {1,-9} {2}' -f $_.Level, $_.Check, $_.Message) }
Write-Host "Pages checked: $pagesChecked  PASS: $pass  WARN: $warn  FAIL: $failN"
Write-Host "Report: $reportPath"
if ($failN -eq 0) {
    Write-Host 'SEO-ADSENSE READY'
    exit 0
}
Write-Host "NOT READY: $failN failures"
exit 1
