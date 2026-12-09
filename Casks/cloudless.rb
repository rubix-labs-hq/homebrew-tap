cask "cloudless" do
  arch arm: "arm64", intel: "x64"

  version "2.7.12"
  sha256 arm:   "4e22ddf7e0140153a18f761b429182fb4f2392620c05ac432192bf907e5a307a",
         intel: "cd5d80841a91c120aac8053c9d1fb7b8e6fbfb4c03d9b08f7184033a64b5a063"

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
