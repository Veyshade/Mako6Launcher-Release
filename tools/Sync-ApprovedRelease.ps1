[CmdletBinding()]
param(
    [Parameter(Mandatory=$true)][string]$Tag,
    [switch]$ReviewCompleted,
    [switch]$Preview,
    [switch]$Push
)
$ErrorActionPreference='Stop'
$repo='Veyshade/Mako6Launcher-Release'
$root=Split-Path -Parent $PSScriptRoot
if($Tag -notmatch '^v[0-9]+\.[0-9]+\.[0-9]+$'){throw 'Use a stable version tag such as v1.0.156.'}
if(!$Preview -and !$ReviewCompleted){throw 'Complete package, dependencies, and licensing review before changing distribution status.'}
$raw=gh api "repos/$repo/releases/latest"
if($LASTEXITCODE -ne 0){throw 'GitHub latest release lookup failed.'}
$release=$raw | ConvertFrom-Json
if($release.tag_name -cne $Tag -or $release.draft -or $release.prerelease){throw 'Only the current published stable release can be listed.'}
$assets=@($release.assets | Where-Object {$_.name -ceq 'Mako6Launcher.exe'})
if($assets.Count -ne 1){throw 'Exactly one Mako6Launcher.exe release asset is required.'}
$asset=$assets[0]
$expected="https://github.com/$repo/releases/download/$Tag/Mako6Launcher.exe"
if($asset.state -ne 'uploaded' -or $asset.browser_download_url -cne $expected -or $asset.digest -notmatch '^sha256:[0-9a-fA-F]{64}$' -or $asset.size -le 0 -or $asset.size -gt 536870912){throw 'Release asset URL, size, or SHA-256 digest is invalid.'}
if(@($release.assets | Where-Object {$_.name -ceq 'SHA256SUMS.txt' -and $_.state -eq 'uploaded'}).Count -ne 1){throw 'The release must include the updater fallback SHA256SUMS.txt.'}
# The file is generated solely from verified official release metadata.
$catalog=[ordered]@{
    schemaVersion=1
    distribution=[ordered]@{state='active';message='The latest approved public installer is available.'}
    updatedAt=[DateTime]::UtcNow.ToString('yyyy-MM-dd')
    builds=@([ordered]@{
        version=$Tag.Substring(1);tag=$Tag;publishedAt=$release.published_at;channel='Current';status='approved';notes='Current reviewed public release.'
        downloads=@([ordered]@{kind='installer';label='Install';url=$asset.browser_download_url;sha256=$asset.digest.Substring(7).ToLowerInvariant();size=[long]$asset.size})
    })
}
$json=$catalog | ConvertTo-Json -Depth 12
if($Preview){$json;return}
$path=Join-Path $root 'catalog.json'
[IO.File]::WriteAllText($path,$json,(New-Object System.Text.UTF8Encoding($false)))
if($Push){
    $branch=git -C $root branch --show-current
    if($LASTEXITCODE -ne 0 -or $branch -cne 'gh-pages'){throw 'Expected gh-pages checkout; catalog written locally only.'}
    git -C $root add -- catalog.json
    if($LASTEXITCODE -ne 0){throw 'Unable to stage catalog.'}
    git -C $root commit --only -m "List reviewed launcher $Tag" -- catalog.json
    if($LASTEXITCODE -ne 0){throw 'Commit failed; inspect the local catalog.'}
    git -C $root push origin gh-pages
    if($LASTEXITCODE -ne 0){throw 'Push failed; catalog remains local.'}
}
Write-Output "Synchronized reviewed public release $Tag."
