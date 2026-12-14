cask "cloudless" do
  arch arm: "arm64", intel: "x64"

  version "2.7.21"
  sha256 arm:   "ac0951dac47b1b779610e19b81c28310f06144d0df1af8866837070a3ab109a3",
         intel: "5ba5d04796b762988d1d34fafc7b43553bd1343263cbef0275c17d56324c22a0"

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
