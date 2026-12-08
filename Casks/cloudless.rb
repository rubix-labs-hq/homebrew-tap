cask "cloudless" do
  arch arm: "arm64", intel: "x64"

  version "2.7.11"
  sha256 arm:   "d93ab633dd709c11b6311bd87c91568971b0190186b8e2284d0c75f95ca5a6b4",
         intel: "9b797669e7d03468447b7147ab18c66a263e32f2f21c94afc0264247448adf6f"

  url "https://github.com/aryarashid/cloudless/releases/download/v#{version}/Cloudless-#{version}-mac-#{arch}.dmg"
  name "Cloudless"
  desc "Private local AI desktop app"
  homepage "https://becloudless.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Cloudless.app"

  zap trash: [
    "~/.cloudless",
    "~/Library/Application Support/Cloudless",
    "~/Library/Caches/@cloudlessdesktop-updater",
    "~/Library/Caches/ai.cloudless.desktop.ShipIt",
    "~/Library/Preferences/ai.cloudless.desktop.plist",
    "~/Library/Saved Application State/ai.cloudless.desktop.savedState",
  ]
end
