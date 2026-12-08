cask "cloudless" do
  arch arm: "arm64", intel: "x64"

  version "2.7.10"
  sha256 arm:   "0bf07d544ccb625823dd6ab049ac23b2e9b48f69a9228ec4e4e456a2e681d7d1",
         intel: "794ba6f72ab0561375ae06d8d14275bbe6ddf0db8f366bf23846203afaa95317"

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
