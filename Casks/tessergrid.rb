cask "tessergrid" do
  version "0.2.0"
  sha256 "5ca595cdbf5ccabc57478f73f3211c1b10c385efcf56a73c79bb7b63ed1a140f"

  url "https://github.com/TesserGrid/tessergrid-macos/releases/download/v#{version}/TesserGrid-#{version}-macos-universal.zip"
  name "TesserGrid"
  desc "Menu bar window manager with regular and dynamic mosaic grids"
  homepage "https://github.com/TesserGrid/tessergrid-macos"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "TesserGrid.app"

  zap trash: "~/Library/Application Support/TesserGrid"

  caveats <<~EOS
    TesserGrid is currently ad-hoc signed (not notarized with a Developer ID).
    If macOS Gatekeeper blocks the first launch, either:
      1. Open System Settings -> Privacy & Security and click "Open Anyway", or
      2. Run: xattr -cr /Applications/TesserGrid.app

    Then grant Accessibility permission in System Settings -> Privacy & Security -> Accessibility.
  EOS
end
