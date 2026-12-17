$ErrorActionPreference = "Stop"

$repo = "https://github.com/Amanuel-Tesfaye-R/mobile-preview-plugin.git"
$pluginsRoot = Join-Path $env:USERPROFILE ".gemini\config\plugins"
$dest = Join-Path $pluginsRoot "mobile-preview"

New-Item -ItemType Directory -Force -Path $pluginsRoot | Out-Null

if (Test-Path (Join-Path $dest ".git")) {
  Write-Host "Updating existing Mobile Preview plugin at $dest..." -ForegroundColor Cyan
  git -C $dest pull --ff-only
} elseif (Test-Path $dest) {
  Write-Host "Backing up existing folder and installing fresh copy..." -ForegroundColor Yellow
  Move-Item -Path $dest -Destination "$dest.bak.$(Get-Date -Format 'yyyyMMddHHmmss')"
  git clone $repo $dest
} else {
  Write-Host "Installing Mobile Preview plugin to $dest..." -ForegroundColor Cyan
  git clone $repo $dest
}

Write-Host ""
Write-Host "Mobile Preview plugin installed successfully!" -ForegroundColor Green
Write-Host "Next steps:"
Write-Host "  1. Open Customizations -> Plugins"
Write-Host "  2. Toggle 'mobile-preview' ON"
Write-Host "  3. Open Mobile Preview from the side pane"
