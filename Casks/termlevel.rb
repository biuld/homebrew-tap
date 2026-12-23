cask "termlevel" do
  arch arm: "arm64"

  version "0.3.2"
  sha256 "63a9ebaabc84c2898dcee933423c0631204f7d1c1305d21005f3ae5722afd111"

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
