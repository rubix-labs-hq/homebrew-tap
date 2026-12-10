cask "cloudless" do
  arch arm: "arm64", intel: "x64"

  version "2.7.13"
  sha256 arm:   "31d0923a2fbdb0621e1e0284d9d034fa7dfb58392bcdd04ec2b83ac7c65444c2",
         intel: "0a868a3fd7c8f5da98189b71638fa4a696273e7c9b7e8648d0d2b9138d2b9260"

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
