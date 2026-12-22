cask "tessergrid" do
  version "0.1.0"
  sha256 "a7f4a1e4ee0eb9eb94045b4ffe826a63ca388c4ce236793cf921911845452035"

  url "https://github.com/TesserGrid/tessergrid-macos/releases/download/v#{version}/TesserGrid-#{version}-macos-universal.zip"
  name "TesserGrid"
  desc "Menu bar window manager with regular and dynamic mosaic grids"
  homepage "https://github.com/TesserGrid/tessergrid-macos"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "TesserGrid.app"

  zap trash: "~/Library/Application Support/TesserGrid"
end
