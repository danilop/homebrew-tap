cask "maze-explorer" do
  version "2.1.3"
  sha256 "fc709726ebaf4962d5bf30d5e1bf9b817c68e2eb24ecf08dd0cfafe2bd928783"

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
