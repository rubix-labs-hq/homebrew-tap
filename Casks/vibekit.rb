cask "vibekit" do
  version "1.4.17"
  sha256 "422732e14c320477fae55931e86fd864029638b6c8189b7259c4e957fa1b73e3"

  url "https://github.com/aryarashid/vibekit/releases/download/v#{version}/Vibe-Kit-#{version}.zip"
  name "Vibe Kit"
  desc "Menu bar manager for local dev servers"
  homepage "https://aryarashid.github.io/vibekit/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Vibe Kit.app"

  zap launchctl: "dev.vibekit.lid-sleep",
      delete:    [
        "/Library/Application Support/Vibe Kit",
        "/Library/LaunchDaemons/dev.vibekit.lid-sleep.plist",
        "/Library/PrivilegedHelperTools/dev.vibekit.lid-sleep",
      ],
      trash:     [
        "~/Library/Application Support/VibeKit",
        "~/Library/Logs/VibeKit",
        "~/Library/Preferences/dev.vibekit.VibeKit.plist",
      ]
end
