cask "sony-hub" do
  version "1.2.0"
  sha256 "2cb0cba63f5ccc67ba9b9bf6056b2467d9d4ca1ceba9bda8577744e27e0d2dba"

  url "https://github.com/gst537/SonyHub/releases/download/v#{version}/Sony-Hub-v#{version}-macOS-Universal.dmg"
  name "Sony Hub"
  desc "Native SwiftUI menu bar controller for Sony headphones and earbuds"
  homepage "https://gst537.github.io/SonyHub/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Sony Hub.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Sony Hub.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Preferences/com.tarun.xm6hub.plist",
    "~/Library/Application Support/Sony Hub",
  ]
end
