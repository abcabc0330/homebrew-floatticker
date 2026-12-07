cask "floatticker" do
  version "0.1.0"
  sha256 "494f6ce0f6788932b29178dbb97fafa6e8a3d3608f3b4544686d21ccdcd84a46"

  url "https://floatticker.com/downloads/FloatTicker_#{version}_universal.dmg"
  name "FloatTicker"
  desc "Floating market ticker with live quotes in the menu bar"
  homepage "https://floatticker.com/"

  # Minimum OS comes from the bundle's LSMinimumSystemVersion (10.15).

  app "FloatTicker.app"

  # The build is ad-hoc signed but not notarized (no Developer ID). Without this,
  # Gatekeeper leaves the quarantined bundle hanging at dyld on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/FloatTicker.app"],
                   sudo: false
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
