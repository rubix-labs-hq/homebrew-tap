cask "cloudless" do
  arch arm: "arm64", intel: "x64"

  version "2.7.5"
  sha256 arm:   "628f658088c1b21d5cfe1fb40100c88a0f639e23bdbb5d459aa2b49723d754e0",
         intel: "80a2a0ec289426c8a471e61f9c146a6b65f50c7d90ccfad36957f7db00d3dc23"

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
