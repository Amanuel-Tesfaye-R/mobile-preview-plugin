<p align="center">
  <img src="./assets/banner.png" alt="Mobile Preview Plugin Banner" width="100%" />
</p>

<p align="center">
  <img src="./assets/logo.png" alt="Mobile Preview Logo" width="72" height="72" />
</p>

<h1 align="center">Mobile Preview Plugin</h1>

<p align="center">
  <a href="./LICENSE"><img src="https://img.shields.io/badge/License-MIT-black.svg" alt="MIT License" /></a>
  <a href="#install-in-5-seconds"><img src="https://img.shields.io/badge/npm-antigravity--mobile--preview-cb3837.svg" alt="npm package" /></a>
  <a href="#project-structure"><img src="https://img.shields.io/badge/Dependencies-Zero-22c55e.svg" alt="Zero Dependencies" /></a>
  <a href="#supported-devices"><img src="https://img.shields.io/badge/Devices-8%20Frames-60a5fa.svg" alt="8 Device Frames" /></a>
  <a href="./llms.txt"><img src="https://img.shields.io/badge/AI%20Agents-llms.txt%20%2B%20AGENTS.md-7c3aed.svg" alt="AI Agent Ready" /></a>
</p>

A sleek, zero-dependency **mobile device frame previewer plugin** for the **Antigravity desktop app** side pane. Preview any `localhost` dev server (Next.js, Vite, Astro, React, Tailwind) or live HTTPS app inside realistic **iPhone 16, iPhone 15 Pro Max (Dynamic Island), Galaxy S24 Ultra, Pixel 9 Pro, and iPad Mini** frames without leaving your workspace.

---

## Install in 5 Seconds

### Option A: One-Command Install via `npx` (Recommended)

```bash
npx antigravity-mobile-preview
```

Or install directly from GitHub via `npx`:

```bash
npx github:Amanuel-Tesfaye-R/mobile-preview-plugin
```

### Option B: Ask Your AI Agent
Paste this prompt into your AI coding agent:

```text
Install the Mobile Preview plugin from https://github.com/Amanuel-Tesfaye-R/mobile-preview-plugin
```

> This repository includes [`llms.txt`](./llms.txt), [`AGENTS.md`](./AGENTS.md), and a bundled [`skills/mobile-preview/SKILL.md`](./skills/mobile-preview/SKILL.md) so AI agents can automatically install, update, and guide you through using it.

### Option C: One-Line Terminal Script

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/Amanuel-Tesfaye-R/mobile-preview-plugin/main/install.ps1 | iex
```

**macOS / Linux:**
```bash
curl -fsSL https://raw.githubusercontent.com/Amanuel-Tesfaye-R/mobile-preview-plugin/main/install.sh | bash
```

### Option D: Manual Git Clone

```bash
git clone https://github.com/Amanuel-Tesfaye-R/mobile-preview-plugin.git ~/.gemini/config/plugins/mobile-preview
```

### Enable the Plugin
1. Open **Customizations -> Plugins** in the Antigravity desktop app.
2. Toggle **mobile-preview** to **On**.
3. Open **Mobile Preview** from the side pane toggle.

---

## Live Plugin Screenshot

<p align="center">
  <img src="./assets/preview-screenshot.png" alt="Mobile Preview Live Side-Pane Screenshot" width="380" />
</p>

---

## Features

- **Minimal Floating Toolbar**: Pure black canvas (with a one-click light stage toggle) and two compact floating dark-glass control pills.
- **Realistic Device Hardware**: Precision hairline bezels, Dynamic Island with camera lens, notch, punch-hole camera, live clock, crisp vector signal/Wi-Fi/battery icons, and home indicator.
- **Smart Address Bar**:
  - Enter a full URL (`https://example.com`)
  - Enter a port number directly (`3000` -> `http://localhost:3000`)
  - Enter a relative path (`/admin` or `/settings`) to jump within the current site
  - Back, Forward, and Reload navigation
- **Quick Port Picker (Gear Icon)**: One-click presets for `:3000`, `:5173`, `:4321`, `:8080`, plus a custom port input.
- **Saved Bookmarks (Globe Icon)**: Bookmark your live deployments locally in browser storage.
- **Stage Controls**: Auto-fit zoom (or fixed `50%` to `115%`), Portrait/Landscape rotation, and Power standby mode.
- **Zero External Dependencies**: Pure HTML/CSS/JS sidecar served via Node.js and `sidecar_sdk`.

---

## Supported Devices

| Device | Viewport (px) | Hardware Cutout |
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

## How to Use

### Top Control Pill
1. **Device Dropdown (`IPHONE 16`)**: Switch between iPhone, Android, and iPad frames. The dimensions caption below the device updates live.
2. **Zoom Dropdown (`Auto`)**: Automatically scales the device to fit your side pane height, or lock a manual scale (`50%` to `115%`).
3. **Rotate**: Switches between Portrait and Landscape orientation.
4. **Moon Icon**: Toggles the stage background between pure black and light gray.
5. **Power Icon**: Switches between your live preview and the clean standby screen.
6. **Globe Icon**: Opens your saved URL bookmarks and lets you save the current URL with one click.
7. **Gear Icon**: Opens quick `localhost` dev ports (`:3000`, `:5173`, `:4321`, `:8080`) or lets you open any custom port.

### Address Bar Pill
- Use **Back (`<`)**, **Forward (`>`)**, and **Reload (`↻`)** to navigate inside your preview.
- Type a full URL, a port like `3000`, or a route like `/dashboard` and press **Enter**.

---

## Project Structure

```text
mobile-preview-plugin/
├── plugin.json                        # Plugin manifest
├── llms.txt                           # Machine-readable guide for AI agents
├── AGENTS.md                          # Agent install & troubleshooting instructions
├── install.ps1                        # Windows PowerShell one-line installer
├── install.sh                         # macOS / Linux one-line installer
├── LICENSE                            # MIT License
├── README.md                          # Documentation
├── skills/
│   └── mobile-preview/
│       └── SKILL.md                   # Bundled AI agent skill
└── sidecars/
    └── device_preview/
        ├── sidecar.json               # Sidecar UI entrypoint (aux side pane)
        ├── package.json               # ESM package definition
        ├── main.mjs                   # Node sidecar server
        └── index.html                 # Device frames, floating pills, and controls
```

---

## Troubleshooting

- **Site refuses to connect inside the frame**: Some third-party sites send `X-Frame-Options: DENY` or `Content-Security-Policy: frame-ancestors 'none'` headers that block embedding in iframes. Your own `localhost` servers and Next.js/React/Vite deployments work out of the box.
- **Login cookies not persisting inside the iframe**: When previewing a remote HTTPS app inside an iframe, production session cookies should include `SameSite=None; Secure; Partitioned` and perform a hard redirect (`window.location.replace("/")`) after login.
- **Local edits not showing up**: Closing and reopening the side pane preserves the cached webview. Click inside the Mobile Preview pane and press `Ctrl+R` (`Cmd+R` on macOS) or right-click -> **Reload**.

---

## Searchable Keywords & Use Cases

Built for anyone looking for:
- **Antigravity app mobile preview** (side-pane phone previewer outside the IDE)
- **iPhone 16 / iPhone 15 Pro Max Dynamic Island preview** inside your coding workspace
- **WebFrame Pro style mobile frame** for `localhost:3000`, `localhost:5173`, Next.js, Vite, React, and Tailwind CSS
- **Responsive mobile simulator & phone mockup** with Galaxy S24 Ultra, Pixel 9 Pro, iPhone SE, and iPad Mini viewports
- **AI-agent installable plugin** with `llms.txt`, `AGENTS.md`, and bundled `SKILL.md`

---

## License

MIT License. See [LICENSE](./LICENSE).
