cask "termlevel" do
  arch arm: "arm64"

  version "0.3.3"
  sha256 "0f5d9daae06692946ca28a54a0e5bcac765304a07794683f45e7ad61d0a816de"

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
