cask "maze-explorer" do
  version "2.1.4"
  sha256 "e6f8cc81a6a63d8cc90ef9ff4061f6f0b90d5ac50899733b4eb82c9e81900540"

  url "https://maze.danilop.net/download/Maze-Explorer-#{version}.dmg?src=homebrew"
  name "Maze Explorer"
  desc "Cozy maze adventure game with no combat"
  homepage "https://maze.danilop.net/"

  livecheck do
    url "https://maze.danilop.net/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Maze Explorer.app"

  zap trash: "~/Library/Containers/net.danilop.app.Maze"
end
