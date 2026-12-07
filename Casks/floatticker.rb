cask "floatticker" do
  version "0.1.0"
  sha256 "d3b86d897b8d7577cb40964f25e9f96d426d790cd05a98004b671dc52d67da6c"

  url "https://floatticker.com/downloads/FloatTicker_#{version}_universal.dmg"
  name "FloatTicker"
  desc "Floating market ticker with live quotes in the menu bar"
  homepage "https://floatticker.com/"

  # Universal build: one download for Apple Silicon and Intel.
  depends_on macos: ">= :catalina"

  app "FloatTicker.app"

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
