# Builds dist/linkedin-post-writer-v<version>.zip with the plugin files at the root.
# Usage: ./build.ps1
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot

$manifestPath = '.claude-plugin/plugin.json'
try {
    $manifest = Get-Content -Raw -LiteralPath $manifestPath | ConvertFrom-Json
} catch {
    throw "$manifestPath is not valid JSON: $($_.Exception.Message)"
}
if ($manifest.version -notmatch '^\d+\.\d+\.\d+$') {
    throw "plugin.json version '$($manifest.version)' is not in x.y.z form."
}
if ($manifest.name -ne 'linkedin-post-writer') {
    throw "plugin.json name '$($manifest.name)' is not 'linkedin-post-writer'."
}

$skill = 'skills/linkedin-post-writer/SKILL.md'
if (-not (Test-Path -LiteralPath $skill)) { throw "Missing $skill" }
$head = (Get-Content -LiteralPath $skill -TotalCount 5) -join "`n"
if ($head -notmatch '(?m)^name:\s*linkedin-post-writer\s*$') {
    throw "$skill frontmatter name does not match the plugin name."
}

# Every reference file SKILL.md mentions must exist.
$skillText = Get-Content -Raw -LiteralPath $skill
foreach ($m in [regex]::Matches($skillText, 'references/[\w-]+\.md')) {
    $ref = Join-Path 'skills/linkedin-post-writer' $m.Value
    if (-not (Test-Path -LiteralPath $ref)) { throw "SKILL.md refers to missing file $($m.Value)" }
}

$include = @('.claude-plugin', 'skills', 'NOTICE.txt', 'LICENSE', 'third-party-licenses')
foreach ($item in $include) {
    if (-not (Test-Path -LiteralPath $item)) { throw "Missing $item" }
}

New-Item -ItemType Directory -Force -Path 'dist' | Out-Null
$zip = "dist/linkedin-post-writer-v$($manifest.version).zip"
if (Test-Path -LiteralPath $zip) { Remove-Item -LiteralPath $zip -Force }

# Compress-Archive in Windows PowerShell 5.1 skips dot-folders such as
# .claude-plugin, so build the zip with System.IO.Compression instead.
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$root = (Get-Location).Path
$archive = [System.IO.Compression.ZipFile]::Open((Join-Path $root $zip), 'Create')
try {
    foreach ($item in $include) {
        $files = if ((Get-Item -LiteralPath $item -Force).PSIsContainer) {
            Get-ChildItem -LiteralPath $item -Recurse -File -Force
        } else {
            Get-Item -LiteralPath $item -Force
        }
        foreach ($f in $files) {
            $entry = $f.FullName.Substring($root.Length + 1).Replace('\', '/')
            [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, $f.FullName, $entry) | Out-Null
        }
    }
} finally {
    $archive.Dispose()
}

Write-Output "Built $zip"
