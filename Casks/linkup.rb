cask "linkup" do
  version "0.3.0"
  sha256 :no_check

  if Hardware::CPU.intel?
    url "https://github.com/Hootsworth/LinkUp/releases/download/v#{version}/LinkUp_#{version}_x64.dmg"
  else
    url "https://github.com/Hootsworth/LinkUp/releases/download/v#{version}/LinkUp_#{version}_aarch64.dmg"
  end

  name "LinkUp"
  desc "High-performance, decentralized peer-to-peer remote desktop application"
  homepage "https://linkup.singulr.tech"

  livecheck do
    url "https://github.com/Hootsworth/LinkUp/releases"
    strategy :github_releases
  end

  app "LinkUp.app"

  zap trash: [
    "~/.gemini/antigravity-ide",
    "~/Library/Application Support/linkup",
    "~/Library/Preferences/tech.singulr.linkup.plist",
    "~/Library/Saved Application State/tech.singulr.linkup.savedState",
  ]
end
