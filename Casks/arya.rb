cask "arya" do
  version "1.5.2"
  sha256 "0f4b87eb64762a2a24e632e0d56fd16bb9395d8f209da6b4e05fe35907c2d4a7"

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
