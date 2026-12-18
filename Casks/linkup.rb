cask "linkup" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.1"
  sha256 arm:   "7ce59e548bc6fd289451773fd51eb9dc2beabee14c4520fba33f209415673001",
         intel: "bb756a1f39f16fe2f0e12c7b6c77f998727df1073050ad1269b7cca1da2648d1"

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
