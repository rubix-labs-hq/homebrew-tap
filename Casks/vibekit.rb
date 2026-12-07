cask "vibekit" do
  version "1.4.12"
  sha256 "0ddb4a2ad585c0dad435eb4bae923c95861570f0e98e01b17008a3cfb1ec3d88"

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
