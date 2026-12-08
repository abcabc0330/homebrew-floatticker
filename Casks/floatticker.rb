cask "floatticker" do
  version "0.2.0"
  sha256 "f63dfe3eb79f047ca4a0012ae851d5712002b44088106d6741cf1a2fe7285815"

  url "https://floatticker.com/downloads/FloatTicker_#{version}_universal.dmg"
  name "FloatTicker"
  desc "Floating market ticker with live quotes in the menu bar"
  homepage "https://floatticker.com/"

  # Minimum OS comes from the bundle's LSMinimumSystemVersion (10.15).

  app "FloatTicker.app"

  # The build is ad-hoc signed but not notarized (no Developer ID). Without this,
  # Gatekeeper leaves the quarantined bundle hanging at dyld on first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/FloatTicker.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.floatticker.desktop",
    "~/Library/Caches/com.floatticker.desktop",
  ]

  caveats <<~EOS
    FloatTicker is not notarized by Apple yet, so macOS may block the first launch.
    Either right-click the app and choose Open, or allow it under
    System Settings → Privacy & Security → "Open Anyway".

    The app runs in the menu bar only (no Dock icon). Press ⌥⇧S for settings,
    ⌥⇧T to hide/show the overlay, ⌥⇧D for discreet office mode.
  EOS
end
