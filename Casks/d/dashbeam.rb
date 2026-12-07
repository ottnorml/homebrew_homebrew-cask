cask "dashbeam" do
  version "0.7.3"
  sha256 "5ef63b26ac2aa25022fe58045e4a8dd34aa182e7f6f7a2ae672cf4b2f210b21b"

  url "https://github.com/tonyantony300/dashbeam/releases/download/v#{version}/DashBeam_#{version}_universal.dmg"
  name "DashBeam"
  desc "Peer-to-peer file transfer application"
  homepage "https://dashbeam.net/"

  auto_updates true

  app "DashBeam.app"

  uninstall quit: "com.dashbeam.desktop"

  zap trash: [
    "~/Library/Application Support/com.dashbeam.desktop",
    "~/Library/Caches/com.dashbeam.desktop",
    "~/Library/Logs/com.dashbeam.desktop",
    "~/Library/Preferences/com.dashbeam.desktop.plist",
    "~/Library/WebKit/com.dashbeam.desktop",
  ]
end
