# Copy all project assets into public/assets for Firebase Hosting and (optionally) deploy.
# Usage: Open PowerShell at project root and run:
#   .\scripts\deploy_assets.ps1
# Ensure you have both the Firebase CLI installed and you've run `firebase init hosting`.

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$assetsSrc = Join-Path $projectRoot '..\assets'
$publicAssets = Join-Path $projectRoot '..\public\assets'

# Normalize paths
$assetsSrc = Resolve-Path -Path $assetsSrc
$publicAssets = Resolve-Path -Path $publicAssets -ErrorAction SilentlyContinue

if (-not $publicAssets) {
    Write-Host "Creating public/assets directory..."
    New-Item -ItemType Directory -Path (Join-Path $projectRoot '..\public') -Force | Out-Null
    New-Item -ItemType Directory -Path (Join-Path $projectRoot '..\public\assets') -Force | Out-Null
    $publicAssets = Resolve-Path -Path (Join-Path $projectRoot '..\public\assets')
}

Write-Host "Copying assets from $assetsSrc to $publicAssets..."
# Copy recursively, overwrite existing
Get-ChildItem -Path $assetsSrc -Recurse | ForEach-Object {
    $relative = $_.FullName.Substring($assetsSrc.Path.Length).TrimStart('\')
    $dest = Join-Path $publicAssets.Path $relative
    $destDir = Split-Path -Parent $dest
    if (-not (Test-Path $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null }
    Copy-Item -Path $_.FullName -Destination $dest -Force
}

Write-Host "Assets copied."

# Optional: run firebase deploy (commented out for safety)
# Uncomment the next line to deploy automatically after copying (ensure firebase CLI is logged in and configured)
# firebase deploy --only hosting

Write-Host "Done. If you want to deploy immediately, uncomment the 'firebase deploy' line in this script or run 'firebase deploy --only hosting' yourself."