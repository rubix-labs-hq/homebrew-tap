cask "vibekit" do
  version "1.4.14"
  sha256 "5b92e68ac10e12865ed0431b93e826df987a999996f0a130b2fada0c8ab32d95"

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
