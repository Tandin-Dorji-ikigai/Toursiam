$repoRoot = Split-Path -Parent $PSScriptRoot

function Write-Utf8NoBom($path, $content) {
    [System.IO.File]::WriteAllText($path, $content, [System.Text.UTF8Encoding]::new($false))
}

$tourPackagesPath = Join-Path $repoRoot 'tour-packages.html'
$tourPackages = [System.IO.File]::ReadAllText($tourPackagesPath)

$tourPackages = [regex]::Replace(
    $tourPackages,
    '(?s)\s*<div class="sticky-bar" id="stickyBar">.*?</div>\s*<!-- ------------ LISTING PAGE ------------ -->',
    "`r`n    <!-- ------------ LISTING PAGE ------------ -->"
)

$tourPackages = [regex]::Replace(
    $tourPackages,
    '(?s)\s*<!-- ------------ DETAIL PAGES ------------ -->.*?</div><!-- /pkg-detail -->',
    ''
)

$tourPackagesReplacements = [ordered]@{
    '8 Days ? 7 Nights' = '8 Days - 7 Nights'
    '12 Days ? 11 Nights' = '12 Days - 11 Nights'
    '5 Days ? 4 Nights' = '5 Days - 4 Nights'
    'Bumthang ? monastery visits' = 'Bumthang - monastery visits'
    'experience ? Paro' = 'experience - Paro'
    'profound ? Paro' = 'profound - Paro'
    '4.1 ? The Sustainable Development Fee (SDF)' = '4.1 - The Sustainable Development Fee (SDF)'
    'Child 6?12' = 'Child 6-12'
}

foreach ($pair in $tourPackagesReplacements.GetEnumerator()) {
    $tourPackages = $tourPackages.Replace($pair.Key, $pair.Value)
}

Write-Utf8NoBom $tourPackagesPath $tourPackages

$tourDetailsPath = Join-Path $repoRoot 'tour-details.html'
$tourDetails = [System.IO.File]::ReadAllText($tourDetailsPath)

$tourDetailsReplacements = [ordered]@{
    'Adventure ? Trek' = 'Adventure - Trek'
    '8 Days ? 7 Nights' = '8 Days - 7 Nights'
    'Bumthang ? monastery visits' = 'Bumthang - monastery visits'
    '360? Himalayan panorama' = '360-degree Himalayan panorama'
    'Punakha Dzong ? the winter residence' = 'Punakha Dzong - the winter residence'
    'Cultural ? Luxury' = 'Cultural - Luxury'
    '12 Days ? 11 Nights' = '12 Days - 11 Nights'
    'experience ? Paro' = 'experience - Paro'
    'authentic ? simple rooms' = 'authentic - simple rooms'
    'Wellness ? Short Break' = 'Wellness - Short Break'
    '5 Days ? 4 Nights' = '5 Days - 4 Nights'
    'profound ? Paro' = 'profound - Paro'
    '<span class="sep">?</span>' = '<span class="sep">></span>'
    "pkg.category.split('?')[0].trim()" = "pkg.category.split('-')[0].trim()"
}

foreach ($pair in $tourDetailsReplacements.GetEnumerator()) {
    $tourDetails = $tourDetails.Replace($pair.Key, $pair.Value)
}

Write-Utf8NoBom $tourDetailsPath $tourDetails
