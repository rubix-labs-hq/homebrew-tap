cask "vibekit" do
  version "1.4.10"
  sha256 "fd9bde8283d525cfeb983ea5757d502528e3eee5f4ad8df76a6f6553d3b3ea2a"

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
