cask "linkup" do
  arch arm: "aarch64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "80e2660a7e67e1ca792a46c69764c2ffae168b2d8099372494a8e2de23e0afe2",
         intel: "5b306a1b798fad65db2ee4ba0fee9093297223fe12974cf6ddc8be52cb1c3eea"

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
