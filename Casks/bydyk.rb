cask "bydyk" do
  # The release workflow of Bydyk-Space/bydyk-app rewrites these two lines.
  version "0.1.7"
  sha256 "65082a98c4694e3b9e51561522bfc64b454834f4fbe4fe47f2443166a177d5c4"

  url "https://github.com/Bydyk-Space/bydyk-app/releases/download/v#{version}/Bydyk_#{version}_aarch64.dmg"
  name "Bydyk"
  desc "Local-first task manager and calendar"
  homepage "https://github.com/Bydyk-Space/bydyk-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Bydyk.app"

  # "Start at login" in Settings writes this LaunchAgent.
  uninstall launchctl: "Bydyk",
            quit:      "app.bydyk",
            delete:    "~/Library/LaunchAgents/Bydyk.plist"

  # The encryption key stays in the login keychain under "app.bydyk".
  zap trash: [
    "~/Library/Application Support/app.bydyk",
    "~/Library/Caches/app.bydyk",
    "~/Library/Logs/app.bydyk",
    "~/Library/WebKit/app.bydyk",
  ]

  caveats <<~EOS
    Bydyk is not notarized by Apple yet. On first launch macOS refuses to
    open it; allow it once in System Settings > Privacy & Security >
    "Open Anyway", or run:
      xattr -dr com.apple.quarantine "#{appdir}/Bydyk.app"
  EOS
end
