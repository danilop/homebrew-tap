cask "pinsharp" do
  version "1.0"
  sha256 "3ad7d21a5f69f7bc9285e46166c29e69d5847f91c24d6fd2ce63f6e7098a9ce8"

  url "https://pinsharp.danilop.net/download/Pinsharp-#{version}.dmg?src=homebrew"
  name "Pinsharp"
  desc "Upscale and deblur photos with local models"
  homepage "https://pinsharp.danilop.net/"

  livecheck do
    url "https://pinsharp.danilop.net/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Pinsharp.app"

  # Only with --zap, and to the Trash. This removes the downloaded models too.
  zap trash: [
    "~/Library/Application Scripts/net.danilop.app.Pinsharp",
    "~/Library/Containers/net.danilop.app.Pinsharp",
  ]
end
