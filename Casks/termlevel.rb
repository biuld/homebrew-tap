cask "termlevel" do
  arch arm: "arm64"

  version "0.2.1"
  sha256 "f4d02ccd99f0e7e8c8a052be173a08b3339e7494a510521220872b3c0de81a18"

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
    Install with `--no-quarantine`, or clear the quarantine attribute after installation:
      xattr -dr com.apple.quarantine "#{appdir}/Termlevel.app"
  EOS
end
