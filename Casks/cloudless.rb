cask "cloudless" do
  arch arm: "arm64", intel: "x64"

  version "2.7.6"
  sha256 arm:   "43b78ce363f3323641d6ec292b01eabf0d95555b5c5d56bc22f1984cfe33d576",
         intel: "0be6edd7b415742f12eec1287187fb0e52b72de5214472169dada7ac140a20c0"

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
