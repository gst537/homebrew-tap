cask "sony-hub" do
  version "1.2.2"
  sha256 "c9d89b363934573e9c700ccd796aa57e181fc6aefe9e2293a730bf265a0a002d"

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
