cask "arya" do
  version "1.4.5"
  sha256 "5d45cd19f4d8b2d851e6d0b63a4a5dbfd03f3bf3481eaabe23683e14f2bc2680"

  url "https://github.com/rubix-labs-hq/arya/releases/download/v#{version}/Arya-#{version}.dmg",
      verified: "github.com/rubix-labs-hq/arya/"
  name "Arya"
  desc "Open-source video, color, motion and shorts editor with an optional AI assistant"
  homepage "https://editwitharya.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Arya.app"

  zap trash: [
    "~/Library/Application Support/Reel",
    "~/Library/Preferences/app.reel.Reel.plist",
    "~/.arya",
  ]
end
