# Homebrew Tap for TesserGrid

Official Homebrew tap for [TesserGrid](https://github.com/TesserGrid/tessergrid-macos) — a native macOS menu bar window manager supporting both regular `Row × Column` and Dynamic Mosaic grids (Universal `arm64` + `x86_64`, macOS 15.0+).

## Install

```bash
brew install --cask --no-quarantine tessergrid/tap/tessergrid
```

> **Note:** Pre-built releases are currently ad-hoc signed rather than notarized with a paid Apple Developer ID, so `--no-quarantine` avoids macOS Gatekeeper blocking the first launch. After installing, launch **TesserGrid** and grant **Accessibility** permission in **System Settings → Privacy & Security → Accessibility**.

## Upgrade

```bash
brew upgrade --cask tessergrid
```

## Uninstall

```bash
brew uninstall --cask tessergrid
# Or also remove saved layouts & settings:
brew uninstall --cask --zap tessergrid
```
