# TFT Service Provider Tools

[![Platform](https://img.shields.io/badge/platform-Windows%2010%2F11%20x64-0078D6)](#installation)
[![Release](https://img.shields.io/github/v/release/forbidden-trove/service-provider-tools?color=C8A86B)](https://github.com/forbidden-trove/service-provider-tools/releases)
[![License: MIT](https://img.shields.io/badge/license-MIT-C8A86B)](LICENSE)

Official **The Forbidden Trove (TFT)** desktop toolkit and **click-through** in-game overlay for Path of Exile 2 service providers — starting with real-time TFT Blacklist & Discord Link verification across **Latin, Cyrillic, Chinese, Japanese, and Korean** account tags on CPU (zero OpenCV, no CUDA required).

---

## Features
- **Single-File Windows Installer (`TFT-Service-Provider-Tools-Setup.exe`, ~33 MB):** Installs cleanly per-user with Start Menu & Desktop shortcuts and standard Windows Uninstall — no Python setup required.
- **Built-In Auto-Updater:** Checks `forbidden-trove/service-provider-tools` releases automatically on launch (and via **Check Updates**). Downloads the new installer, verifies `SHA256SUMS.txt`, upgrades silently, and relaunches while preserving your settings and OCR models in `%APPDATA%\TFT-Service-Provider-Tools`.
- **Real-Time Blacklist + Discord Link Status:** Queries `GET https://api.tftrove.com/blacklist/check` with in-memory TTL caching (10 min Clean / 30 min Blacklisted) and shows color-coded click-through toasts beside the scanned region:
  - **Green (`CLEAN • LINKED`):** Not blacklisted and TFT Discord linked.
  - **Amber (`CLEAN • NOT LINKED`):** Not blacklisted, TFT Discord not linked.
  - **Red (`BLACKLISTED`):** Displays reason, date, Discord link status, and optional alert tone.
- **All-Script Local CPU OCR (Zero OpenCV):** Custom ONNX Runtime PP-OCRv5 engine supporting **Latin, Cyrillic, Chinese (Simplified & Traditional), Japanese (Kanji/Hiragana/Katakana), and Korean (Hangul)**. Models (~41 MB total) download once on first launch into `%APPDATA%\TFT-Service-Provider-Tools\models` and run 100% offline thereafter.
- **Visual Drag-to-Select OCR Region:** Click **"Select Capture Region (Drag)"** (or press `Ctrl+Shift+R`) to draw a capture box over PoE 2, preview it anytime with **"Show Region (2s)"**, or switch to **Around Cursor** mode.
- **Combat-Safe Auto-Check on Right-Click (PoE 2 Focused Only):** Passively triggers `200ms` after short right-clicks inside PoE 2, filtering out combat holds (`>350ms`) and drags (`>16px`), staying completely silent when no `#1234` tag is visible.
- **System Tray + Hybrid Discord Clipboard:** Minimizes cleanly to the Windows notification area and optionally copies `!blacklist AccountName#1234` (or on demand via `F9`).

---

## Safety & ToS Compliance
- **No** game memory reading or process injection
- **No** automated keyboard or mouse macros sent to PoE 2 or Discord
- **No** Discord tokens or self-botting
- Strictly passive Win32 window/process checks, passive input listeners, local CPU OCR, public read-only HTTPS requests (`https://api.tftrove.com/blacklist/check`), and local Windows clipboard support.

---

## Installation

### Option 1: Official Windows Installer (Recommended)
1. Download **`TFT-Service-Provider-Tools-Setup-vX.Y.Z.exe`** from **[GitHub Releases](https://github.com/forbidden-trove/service-provider-tools/releases)**.
2. Run the installer (per-user install, no UAC prompt needed).
3. Launch **TFT Service Provider Tools** — on first launch it downloads the multi-script OCR models (~41 MB) once and runs offline thereafter.
   - *Tip:* If Path of Exile 2 runs **as Administrator**, run **TFT Service Provider Tools** as Administrator too so Windows UIPI permits global hotkeys/clicks while PoE 2 is focused.
4. Run Path of Exile 2 in **Windowed** or **Windowed Fullscreen (Borderless)** mode.

### Option 2: Run from Source (Python 3.10+)
```powershell
git clone https://github.com/forbidden-trove/service-provider-tools.git
cd service-provider-tools
python -m venv .venv
.\.venv\Scripts\pip install -r requirements.txt
.\.venv\Scripts\python main.py
```

---

## Controlled Release Process
Releases are built strictly through GitHub Actions (`.github/workflows/release.yml`):
1. Bump `__version__` in `version.py` and document changes in `CHANGELOG.md`.
2. Commit and push to `main`.
3. Create and push the matching tag (`git tag vX.Y.Z && git push origin vX.Y.Z`).
4. CI verifies the git tag matches `version.py`, runs the full test suite, embeds Windows FileVersion metadata, builds `TFT-Service-Provider-Tools-Setup-vX.Y.Z.exe` + `SHA256SUMS.txt`, and publishes the GitHub Release.

To build locally (requires [Inno Setup 6](https://jrsoftware.org/isinfo.php)):
```powershell
.\.venv\Scripts\pip install pyinstaller
.\build_exe.ps1
```

---

## Hotkeys & Controls

| Trigger / Hotkey | Action |
| :--- | :--- |
| **Right-Click in PoE 2** *(auto)* | Waits `200ms`, extracts `AccountName#1234`, checks TFT API, shows click-through toast beside the scanned region. |
| **`F6`** | Manual scan on demand. |
| **`F9`** | Copy `!blacklist <AccountName#1234>` for the last detected player to clipboard. |
| **`F7`** | Toggle automatic right-click checks ON/OFF (handy while mapping). |
| **`F10`** | Clear the in-memory TFT API TTL cache. |
| **`Ctrl+Shift+R`** | Open the drag-to-select OCR region overlay. |
| **`Ctrl+F7`** | Toggle saving raw and preprocessed OCR crops into `debug/`. |

---

## Disclaimer
Not affiliated with Grinding Gear Games. Built for **The Forbidden Trove** community under the [MIT License](LICENSE).
