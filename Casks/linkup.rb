cask "linkup" do
  arch arm: "aarch64", intel: "x64"

  version "1.2.1"
  sha256 arm:   "32cbde08edd1cfdc512d27670ab0d6d22e94d87cc4a19865e5fbc0febebc1a68",
         intel: "d919777711159f36890d3ed94ee486b5693761709ae207ca93f168bcd2b049cd"

  url "https://github.com/Hootsworth/LinkUp/releases/download/v#{version}/LinkUp_#{arch}.dmg"
  name "LinkUp"
  desc "Peer-to-peer remote desktop and screen sharing"
  homepage "https://linkup.singulr.tech/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "LinkUp.app"

  zap trash: [
    "~/Library/Application Support/com.linkup.remotedesktop",
    "~/Library/Caches/com.linkup.remotedesktop",
    "~/Library/Preferences/com.linkup.remotedesktop.plist",
    "~/Library/Saved Application State/com.linkup.remotedesktop.savedState",
    "~/Library/WebKit/com.linkup.remotedesktop",
  ]
end
