cask "walkalong" do
  version "1.1.5"
  sha256 "adc1d78056b8156023d736b9fa3049ca112b6eecc787d376c7fc3cfa08f6c2fa"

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
