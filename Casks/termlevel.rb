cask "termlevel" do
  arch arm: "arm64"

  version "0.2.3"
  sha256 "af9545d5890efb19804de6e5c9894f8f97301b1487f6c25582767c8a5bfa2228"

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
