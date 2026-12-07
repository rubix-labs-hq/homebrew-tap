cask "arya" do
  version "1.4.8"
  sha256 "8f58d13764637a96cec4074007a82301234979451d7f66a146f6e8b2f8576ead"

  url "https://github.com/rubix-labs-hq/arya/releases/download/v#{version}/Arya-#{version}.dmg"
  name "Arya"
  desc "Open-source video, color, motion and shorts editor with an optional AI assistant"
  homepage "https://editwitharya.app/"

  livecheck do
    url :url
    regex(/^Arya[._-]v?(\d+(?:\.\d+)+)\.dmg$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        release["assets"]&.filter_map do |asset|
          match = asset["name"]&.match(regex)
          next if match.blank?

          match[1]
        end
      end.flatten
    end
  end

  depends_on macos: :sonoma

  app "Arya.app"

  zap trash: [
    "~/.arya",
    "~/Library/Application Support/Reel",
    "~/Library/Caches/app.reel.Reel",
    "~/Library/Preferences/app.reel.Reel.plist",
  ]
end
