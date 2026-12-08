cask "arya" do
  version "1.4.10"
  sha256 "7c464c3e7092cb21bff279de12a3fdbaeb2baa8462c9a1f2035caf9f3f6b1b93"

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
