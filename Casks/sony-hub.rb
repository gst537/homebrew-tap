cask "sony-hub" do
  version "1.2.1"
  sha256 "9734172a3acf45a41c89e54866169d82c1631631ec28038e05c7a8bc874ffdd6"

  url "https://github.com/gst537/SonyHub/releases/download/v#{version}/Sony-Hub-v#{version}-macOS-Universal.dmg"
  name "Sony Hub"
  desc "Native SwiftUI menu bar controller for Sony headphones and earbuds"
  homepage "https://gst537.github.io/SonyHub/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Sony Hub.app"

  caveats <<~EOS
    Sony Hub is ad-hoc signed without an Apple Developer ID certificate.
    Install with `--no-quarantine` or click Open Anyway in System Settings → Privacy & Security.
  EOS

  zap trash: [
    "~/Library/Preferences/com.tarun.xm6hub.plist",
    "~/Library/Application Support/Sony Hub",
  ]
end
