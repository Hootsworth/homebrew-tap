cask "linkup" do
  arch arm: "aarch64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "81e2f9360e58148498644ae7cf0babd5566fbb7e84564b1339d4cec48e9e4c4c",
         intel: "25d061d7bf077c7f5cbe4f2733a472e1120a66134855198872e4956f4ef66397"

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
