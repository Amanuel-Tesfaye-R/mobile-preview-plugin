# Mobile Preview Plugin

A lightweight, realistic mobile device frame previewer plugin for the **Antigravity desktop app** side pane. Preview any `localhost` dev server or live HTTPS web app inside accurate iPhone, Galaxy, Pixel, and iPad frames without leaving your workspace.

---

## Features

- **Minimal Floating Toolbar**: Pure black canvas (with a one-click light stage toggle) and two compact floating glass control pills.
- **Realistic Device Frames**: Accurate screen dimensions, rounded bezels, Dynamic Island, notch, punch-hole camera, live clock, vector cellular/Wi-Fi/battery status icons, and home indicator.
- **Smart Address Bar**:
  - Enter a full URL (`https://example.com`)
  - Enter a port number directly (`3000` -> `http://localhost:3000`)
  - Enter a relative path (`/settings` or `/admin`) to jump within the current site
  - Back, Forward, and Reload controls
- **Quick Port Picker (Gear Icon)**: One-click presets for common dev ports (`:3000`, `:5173`, `:4321`, `:8080`) plus a custom port input.
- **Saved Bookmarks (Globe Icon)**: Save frequently previewed live URLs locally in your browser storage.
- **Responsive Stage Controls**: Auto-fit zoom (or fixed `50%` to `115%`), Portrait/Landscape rotation, and Power standby mode.
- **Zero External Dependencies**: Pure HTML/CSS/JS sidecar served via Node.js and `sidecar_sdk`.

---

## Supported Devices

| Device | Resolution (px) | Top Cutout |
| :--- | :--- | :--- |
| **iPhone 16** (default) | `393 x 852` | Dynamic Island |
| **iPhone 16 Pro** | `402 x 874` | Dynamic Island |
| **iPhone 15 Pro Max** | `430 x 932` | Dynamic Island |
| **iPhone 14** | `390 x 844` | Notch |
| **iPhone SE** | `375 x 667` | Classic bezel |
| **Galaxy S24 Ultra** | `412 x 915` | Punch-hole |
| **Pixel 9 Pro** | `412 x 915` | Punch-hole |
| **iPad Mini** | `744 x 1133` | Full screen |

---

## Installation & Setup

### 1. Clone into your plugins folder

**Windows (PowerShell):**

```powershell
git clone https://github.com/Amanuel-Tesfaye-R/mobile-preview-plugin.git "$env:USERPROFILE\.gemini\config\plugins\mobile-preview"
```

**macOS / Linux:**

```bash
git clone https://github.com/Amanuel-Tesfaye-R/mobile-preview-plugin.git ~/.gemini/config/plugins/mobile-preview
```

### 2. Enable the plugin

1. Open **Customizations -> Plugins** in the Antigravity desktop app.
2. Locate **mobile-preview** and toggle it **On**.
3. Open **Mobile Preview** from the side pane toggle in the top bar.

> **Tip:** After editing `index.html` locally, click inside the Mobile Preview pane and press `Ctrl+R` (or `Cmd+R` on macOS, or right-click -> **Reload**) to refresh the pane UI.

---

## How to Use

### Top Control Pill
1. **Device Dropdown (`IPHONE 16`)**: Switch between iPhone, Android, and iPad frames. The dimensions label below the phone updates live.
2. **Zoom Dropdown (`Auto`)**: Automatically scales the device to fit your side pane height, or lock a manual scale (`50%` to `115%`).
3. **Rotate**: Toggles Portrait and Landscape orientation.
4. **Moon Icon**: Switches the stage background between pure black and light gray.
5. **Power Icon**: Switches between your live preview and the clean standby screen.
6. **Globe Icon**: Opens your saved URL bookmarks and lets you save the current URL with one click.
7. **Gear Icon**: Opens quick localhost dev ports (`:3000`, `:5173`, `:4321`, `:8080`) or lets you open any custom port number.

### Address Bar Pill
- Use **Back (`<`)**, **Forward (`>`)**, and **Reload (`↻`)** to navigate inside your preview.
- Type a full URL, a port like `3000`, or a route like `/dashboard` and press **Enter**.

---

## Project Structure

```text
mobile-preview-plugin/
├── plugin.json                        # Plugin manifest
├── LICENSE                            # MIT License
├── README.md                          # Documentation
└── sidecars/
    └── device_preview/
        ├── sidecar.json               # Sidecar UI entrypoint config (aux pane)
        ├── package.json               # ESM package definition
        ├── main.mjs                   # Node sidecar server (serves index.html)
        └── index.html                 # Device frames, floating pills, and controls
```

---

## Troubleshooting

- **Site refuses to connect inside the frame**: Some third-party sites send `X-Frame-Options: DENY` or strict `Content-Security-Policy: frame-ancestors 'none'` headers that block embedding in iframes. Your own `localhost` servers and deployed Next.js/React/Vite apps work out of the box.
- **Login cookies not persisting inside the iframe**: Because the preview embeds external HTTPS origins inside an iframe, production session cookies should include `SameSite=None; Secure; Partitioned` if you test authentication against a remote HTTPS deployment inside the preview frame.
- **Changes not showing after editing files**: Closing and reopening the side pane preserves the cached webview. Click inside the pane and press `Ctrl+R` (or right-click -> **Reload**).

---

## License

MIT License. See [LICENSE](./LICENSE).
