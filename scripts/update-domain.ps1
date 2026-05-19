param(
    [string]$Domain
)

$repoRoot = Split-Path -Parent $PSScriptRoot
$domainFile = Join-Path $repoRoot 'site-domain.txt'

if (-not (Test-Path $domainFile)) {
    throw "Missing site-domain.txt"
}

$previousDomain = (Get-Content $domainFile -Raw).Trim()

if (-not $Domain) {
    $Domain = $previousDomain
}

if (-not $Domain) {
    throw "Domain cannot be empty."
}

if ($Domain -notmatch '^https?://') {
    $Domain = "https://$Domain"
}

$Domain = $Domain.TrimEnd('/')
$previousDomain = $previousDomain.TrimEnd('/')
[System.IO.File]::WriteAllText($domainFile, $Domain + [Environment]::NewLine, [System.Text.UTF8Encoding]::new($false))

$targetFiles = @(
    'robots.txt',
    'sitemap.xml',
    'index.html',
    'tour-packages.html',
    'tour-details.html',
    'bike-hiring.html',
    'booking.html',
    'homestays.html',
    'travel-info.html',
    'privacy-policy.html',
    'terms-of-service.html',
    'cookie-policy.html',
    'dragon-trail.html',
    'kingdom-in-full.html',
    'tigers-nest-retreat.html'
)

$suffixes = @(
    '/',
    '/#organization',
    '/#website',
    '/sitemap.xml',
    '/index.html',
    '/tour-packages.html',
    '/tour-details.html',
    '/tour-details.html?pkg=${pkgId}',
    '/bike-hiring.html',
    '/booking.html',
    '/homestays.html',
    '/travel-info.html',
    '/privacy-policy.html',
    '/terms-of-service.html',
    '/cookie-policy.html',
    '/dragon-trail.html',
    '/kingdom-in-full.html',
    '/tigers-nest-retreat.html'
)

foreach ($file in $targetFiles) {
    $path = Join-Path $repoRoot $file
    if (-not (Test-Path $path)) {
        continue
    }

    $content = Get-Content -LiteralPath $path -Raw

    foreach ($suffix in $suffixes) {
        $pattern = [regex]::Escape($previousDomain + $suffix)
        $replacement = $Domain + $suffix
        $content = [regex]::Replace($content, $pattern, $replacement)
    }

    [System.IO.File]::WriteAllText($path, $content, [System.Text.UTF8Encoding]::new($false))
}

Write-Output "Updated site domain to $Domain"
