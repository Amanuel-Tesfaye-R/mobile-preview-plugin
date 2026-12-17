---
name: mobile-preview
description: Preview web apps and localhost dev servers inside realistic mobile device frames (iPhone 16, iPhone 15 Pro Max Dynamic Island, Galaxy S24 Ultra, Pixel 9 Pro, iPad Mini) in the Mobile Preview side pane. Use when the user asks to preview a site on mobile, test responsive mobile layouts, or open a phone frame preview.
---

# Mobile Preview Skill

When the user wants to preview a web app or `localhost` server on a mobile phone frame:

1. Ensure the **mobile-preview** plugin is installed at `~/.gemini/config/plugins/mobile-preview` and enabled in **Customizations -> Plugins**.
2. Guide the user to open the **Mobile Preview** side pane (or surface the UI plugin navigation pill if available).
3. Remind the user they can:
   - Click the **Gear** icon to open common localhost ports (`:3000`, `:5173`, `:4321`, `:8080`) or type any custom port.
   - Click the **Globe** icon to access or save live URL bookmarks.
   - Type a port number (e.g. `3000`), a relative path (e.g. `/dashboard`), or any HTTPS URL directly in the address bar pill.
   - Switch between 8 device frames (`iPhone 16`, `iPhone 16 Pro`, `iPhone 15 Pro Max`, `iPhone 14`, `iPhone SE`, `Galaxy S24 Ultra`, `Pixel 9 Pro`, `iPad Mini`), rotate portrait/landscape, or adjust zoom.
4. If the user edits `sidecars/device_preview/index.html` locally, remind them to click inside the pane and press `Ctrl+R` (`Cmd+R` on macOS) to reload the webview.
