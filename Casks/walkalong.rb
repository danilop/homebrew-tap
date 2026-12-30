cask "walkalong" do
  version "1.1.3"
  sha256 "387aba462e634faaf74b3535807d6a85da6af4faa9b1c1f1082cb9e3639fcce4"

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
