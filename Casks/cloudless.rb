cask "cloudless" do
  arch arm: "arm64", intel: "x64"

  version "2.9.0"
  sha256 arm:   "7d7ba56543064127cbb40931522c95f0e54b5514b8641a638a3df176eceaa32a",
         intel: "606c3798af0d099ca671a409a6a3eb55f576e155d30f27b0d0610261981fcec2"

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
