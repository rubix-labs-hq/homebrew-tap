cask "cloudless" do
  arch arm: "arm64", intel: "x64"

  version "2.7.4"
  sha256 arm:   "5e0ad7db12fdebd8ceef4cf56d73602091ae2bf94a857cf1cebdd0602166b8ee",
         intel: "e12032dfc0df844a033f9b6b6bc82b58409b3989778514010abdf21879f87d38"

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
