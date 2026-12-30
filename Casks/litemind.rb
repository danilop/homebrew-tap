cask "litemind" do
  version "1.0.1"
  sha256 "6cee7f1c0f413b8c95b786f67605bf3de0c61f71df3826f2e7e217e31da6cfe4"

  url "https://litemind.danilop.net/download/LiteMind-#{version}.dmg?src=homebrew"
  name "LiteMind"
  desc "AI assistant that runs on the device"
  homepage "https://litemind.danilop.net/"

  livecheck do
    url "https://litemind.danilop.net/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "LiteMind.app"

  # Only with --zap, and to the Trash. This removes the downloaded models and
  # this Mac's chats; chats synced to iCloud stay there.
  zap trash: [
    "~/Library/Application Scripts/net.danilop.LiteMind",
    "~/Library/Containers/net.danilop.LiteMind",
  ]
end
