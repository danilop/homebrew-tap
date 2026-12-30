cask "walkalong" do
  version "1.1.4"
  sha256 "3cacb21f3a7b8027c4a3cebcb4ff4f935be6beda976c1d755282b9ebbea6833b"

  url "https://walkalong.danilop.net/download/Walkalong-#{version}.dmg?src=homebrew"
  name "Walkalong"
  desc "Audio walking guide for any city"
  homepage "https://walkalong.danilop.net/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Walkalong.app"

  # Only with --zap, and to the Trash. Walks in iCloud Drive are not here.
  zap trash: [
    "~/Library/Application Scripts/net.danilop.app.Hearabouts",
    "~/Library/Containers/net.danilop.app.Hearabouts",
  ]
end
