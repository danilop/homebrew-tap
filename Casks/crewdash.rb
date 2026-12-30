cask "crewdash" do
  version "1.0"
  sha256 "321a808ad9324f620d897bff989f063aceac8f5bd4d2e95ce267acb42ff32a48"

  url "https://crewdash.danilop.net/download/Crewdash-#{version}.dmg?src=homebrew"
  name "Crewdash"
  desc "Shows which Claude Code session needs you, one key per session"
  homepage "https://crewdash.danilop.net/"

  livecheck do
    url "https://crewdash.danilop.net/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Crewdash.app"

  # Only with --zap, and to the Trash.
  zap trash: [
    "~/Library/Application Support/Crewdash",
    "~/Library/Preferences/net.danilop.app.crewdash.plist",
  ]
end
