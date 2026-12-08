cask "cloudless" do
  arch arm: "arm64", intel: "x64"

  version "2.7.8"
  sha256 arm:   "aa393ee7f7dffe2e834369da4e48524d14e578e7b32eff993ccad522aecc7de2",
         intel: "e2fb0046ce3ee972a7d6faa2053e57e5a8da5ae0a78f86026919cde95c85a76f"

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
