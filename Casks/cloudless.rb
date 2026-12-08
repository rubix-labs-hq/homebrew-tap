cask "cloudless" do
  arch arm: "arm64", intel: "x64"

  version "2.7.7"
  sha256 arm:   "0f6e6df2ee4d7b541e577e80aac66e83fa3d8ce47228e7382a72ce9f124cd557",
         intel: "330594981696735943a10c42025f232a1d2df084bc6a4c5c9c3c86218b09523c"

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
