# FloatTicker Homebrew Tap

Homebrew cask for [FloatTicker](https://floatticker.com) — a floating market ticker
for macOS that shows live quotes in the menu bar and over any app.

## Install

```bash
brew install --cask abcabc0330/floatticker/floatticker
```

Or tap first, then install:

```bash
brew tap abcabc0330/floatticker
brew install --cask floatticker
```

## What you get

- **Universal build** — runs natively on Apple Silicon (M1–M4) and Intel Macs
- Floating pill / full-width ticker tape / watchlist card
- Live prices in the menu bar, global hotkeys
- Price alerts with spoken announcements (follows the UI language)
- Light / dark theme, 中文 / English, discreet office mode
- macOS 10.15 (Catalina) or newer

## First launch

The app is not notarized by Apple yet, so macOS may refuse the first launch.
Right-click the app → **Open** → **Open**, or allow it in
**System Settings → Privacy & Security**. This is a one-time step.

## Uninstall

```bash
brew uninstall --cask floatticker
brew uninstall --zap --cask floatticker   # also remove settings
```
