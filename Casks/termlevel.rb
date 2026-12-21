cask "termlevel" do
  arch arm: "arm64"

  version "0.3.0"
  sha256 "2460e47e44146b3d35e3d5b0318d659a8c5e9a8de662e9ff8d78b3767af34252"

  url "https://github.com/biuld/termlevel/releases/download/v#{version}/Termlevel-#{version}-macos-#{arch}.dmg"
  name "Termlevel"
  desc "Native terminal workspace with vertical tabs, tab groups, Files, and Git"
  homepage "https://github.com/biuld/termlevel"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Termlevel.app"
  binary "#{appdir}/Termlevel.app/Contents/MacOS/termleveld"

  zap trash: "~/Library/Application Support/app.termlevel.desktop"

  caveats <<~EOS
    Termlevel is currently ad-hoc signed and not yet Apple notarized.
    Clear the Gatekeeper quarantine attribute after installation:
      xattr -dr com.apple.quarantine "#{appdir}/Termlevel.app"
  EOS
end
