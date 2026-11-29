cask "mini-desktop" do
  version "0.5.0"
  sha256 "403af108aebb9e655ca287ca8d3f5c62de4e4921211cb3c87f9f2c0fee58a189"

  url "https://github.com/biks2013-tools/mini-desktop/releases/download/v#{version}/mini-desktop-#{version}.zip"
  name "mini-desktop"
  desc "Live picture-in-picture miniatures of other Mission Control desktops"
  homepage "https://github.com/biks2013-tools/mini-desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "mini-desktop.app"

  uninstall quit: "com.local.mini-desktop"

  zap trash: [
    "~/.tool-agents/mini-desktop",
    "~/Library/Preferences/com.local.mini-desktop.plist",
  ]

  caveats <<~EOS
    First launch (the app lives in the menu bar, not in the Dock):
      1. Allow Screen Recording when macOS asks (System Settings > Privacy &
         Security > Screen & System Audio Recording), then quit and reopen
         mini-desktop.
      2. Menu-bar icon > Create Config from Example. Without the cmux terminal
         app, open the config and set cmux.liveText to false, then Reload Config.
      3. Menu-bar icon > Watch desktops > tick the desktops to watch.
    Double-clicking a picture to go to its desktop also needs Accessibility.

    Guide: https://github.com/biks2013-tools/mini-desktop#first-run
    "brew uninstall --zap" also removes the configuration and saved state.
  EOS
end
