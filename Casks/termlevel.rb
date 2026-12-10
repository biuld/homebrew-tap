cask "termlevel" do
  arch arm: "arm64"

  version "0.2.0"
  sha256 "5e3120c658a3ec3a16ceec7ada6e9395fd77944da503b85ff7738cc03cb169cd"

  url "https://github.com/biuld/termlevel/releases/download/v#{version}/Termlevel-#{version}-macos-#{arch}.dmg"
  name "Termlevel"
  desc "Native terminal workspace with vertical tabs, tab groups, Files, and Git"
  homepage "https://github.com/biuld/termlevel"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Termlevel.app"
  binary "#{appdir}/Termlevel.app/Contents/MacOS/termleveld"

  caveats <<~EOS
    Termlevel is currently ad-hoc signed and not yet Apple notarized.
    Install with `--no-quarantine`, or clear the quarantine attribute after installation:
      xattr -dr com.apple.quarantine "#{appdir}/Termlevel.app"
  EOS

  zap trash: [
    "~/Library/Application Support/app.termlevel.desktop",
  ]
end
