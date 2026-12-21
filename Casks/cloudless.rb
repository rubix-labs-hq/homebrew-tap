cask "cloudless" do
  arch arm: "arm64", intel: "x64"

  version "2.8.0"
  sha256 arm:   "906f02f76b5de0428cedff31622564b2aa4448ee9500ac22c2d21a9524315a56",
         intel: "c748ccd9cbc78e1f8bd8e1cb593fcb3ebaecbadd51f0c267a395de7a181c4829"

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
