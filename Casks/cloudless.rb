cask "cloudless" do
  arch arm: "arm64", intel: "x64"

  version "2.8.1"
  sha256 arm:   "342d8b12543d34bbd95c1fcc60f1e92058d3e4a155f0362db9c886777b6ebf0e",
         intel: "35ecffd7946510a7d7566b6885b5fe5dc0e333254e8536d3df0ef349af6c304f"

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
