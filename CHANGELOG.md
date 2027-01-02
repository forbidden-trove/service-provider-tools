# Changelog

All notable changes to **TFT Service Provider Tools** will be documented in this file.

## [1.0.2] - 2027-01-02
### Changed
- Replaced application icon (`app_icon.ico`) and launcher logo (`tft_logo.png`) with the new high-resolution official TFT emblem across window title bar, launcher header, System Tray, Desktop/Start Menu shortcuts, and Windows installer.

## [1.0.1] - 2027-01-02
### Changed
- Updated official application branding across UI, System Tray, executable metadata, and Windows installer to **TFT Service Provider Tools** (`TFT-Service-Provider-Tools.exe` / `TFT-Service-Provider-Tools-Setup-v1.0.1.exe`).
- Added seamless in-place upgrade cleanup for legacy `v1.0.0` executable and shortcuts during auto-update.

## [1.0.0] - 2027-01-01
### Added
- Official **The Forbidden Trove** branding, logo, and Windows executable version metadata.
- Controlled versioned CI/CD release pipeline verifying `version.py` matches `v*` git tags, producing `Service-Provider-Tools-Setup-v<version>.exe` and `SHA256SUMS.txt`.
- Built-in GitHub Releases auto-updater (`forbidden-trove/service-provider-tools`) with SHA-256 checksum verification, silent Inno Setup upgrades, and preserved user settings/models in `%APPDATA%\TFT-Service-Provider-Tools`.
- Real-time TFT Public Blacklist API lookup with `blacklisted` and Discord `linked` status (`CLEAN • LINKED`, `CLEAN • NOT LINKED`, `BLACKLISTED`), in-memory TTL caching, and in-flight request deduplication.
- Zero-OpenCV multi-script ONNX CPU OCR engine supporting Latin, Cyrillic, Chinese (Simplified & Traditional), Japanese (Kanji/Hiragana/Katakana), and Korean (Hangul).
- Drag-to-select OCR capture region overlay with 2-second highlight preview and Around Cursor mode.
- Combat-safe passive right-click auto-trigger (PoE 2 focused only), click-through near-scan fade-out toasts, System Tray integration, and hybrid `!blacklist` clipboard support.
