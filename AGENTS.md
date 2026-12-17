# AGENTS.md — Mobile Preview Plugin

Instructions for AI coding agents installing, configuring, or using the **Mobile Preview** plugin.

## What This Plugin Does
Adds a live **Mobile Preview** side-pane webview to the Antigravity desktop app with realistic device frames (iPhone 16, iPhone 16 Pro, iPhone 15 Pro Max Dynamic Island, iPhone 14, iPhone SE, Galaxy S24 Ultra, Pixel 9 Pro, iPad Mini), zoom, rotation, dark/light stage toggle, localhost port picker, and saved URL bookmarks.

## How to Install (Agent Procedure)

### Windows (PowerShell)
```powershell
$dest = "$env:USERPROFILE\.gemini\config\plugins\mobile-preview"
if (Test-Path $dest) {
  git -C $dest pull --ff-only
} else {
  git clone https://github.com/Amanuel-Tesfaye-R/mobile-preview-plugin.git $dest
}
```

### macOS / Linux
```bash
DEST="$HOME/.gemini/config/plugins/mobile-preview"
if [ -d "$DEST/.git" ]; then
  git -C "$DEST" pull --ff-only
else
  git clone https://github.com/Amanuel-Tesfaye-R/mobile-preview-plugin.git "$DEST"
fi
```

### Verify Installation
Confirm these files exist in the target plugin directory:
- `plugin.json`
- `sidecars/device_preview/sidecar.json`
- `sidecars/device_preview/main.mjs`
- `sidecars/device_preview/index.html`

Then instruct the user to enable **mobile-preview** under **Customizations -> Plugins** and open **Mobile Preview** in the side pane.

## Troubleshooting for Agents
- **Auth cookies inside cross-origin HTTPS iframes**: If the user previews a remote HTTPS app (e.g. Vercel) inside the iframe and login bounces back to `/login`, ensure the app's session cookie sets `SameSite=None; Secure; Partitioned` in production and uses a hard redirect (`window.location.replace("/")`) after login.
- **UI edits not appearing**: Closing and reopening the side pane preserves the cached webview. Tell the user to click inside the Mobile Preview pane and press `Ctrl+R` (`Cmd+R` on macOS) or right-click -> **Reload**.
