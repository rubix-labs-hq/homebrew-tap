cask "cloudless" do
  arch arm: "arm64", intel: "x64"

  version "2.7.9"
  sha256 arm:   "bf76e8b9e00318e16a438598dc7fb6a98ffaa6264bfef6375fc7a5531f44d39d",
         intel: "113bb48207c29799e7237864df665f4c3f762ac04309a4bfaa323e1a84c16eea"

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
