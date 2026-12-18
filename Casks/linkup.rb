cask "linkup" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.0"
  sha256 arm:   "3fdc57061ed07f01d8b4512161aa7c03bc1028426d4f5b06131e56a2ecb209b0",
         intel: "efd6e4001b18df3014d0c6e2321923caaa866e8308005ccbd0439ca86c360343"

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
