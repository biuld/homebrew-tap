# Homebrew Tap for Termlevel

Official Homebrew tap for [Termlevel](https://github.com/biuld/termlevel) (latest synced release: `v0.2.1`).

## Install Termlevel (macOS Apple Silicon)

```sh
brew install --cask --no-quarantine biuld/tap/termlevel
```

This installs `Termlevel.app` into `/Applications` and links the bundled `termleveld` CLI into your `PATH`.

> **Note:** Releases are currently ad-hoc signed (not yet Apple notarized). Pass `--no-quarantine` as shown above, or run `xattr -dr com.apple.quarantine /Applications/Termlevel.app` after install.

Upgrade later with:

```sh
brew upgrade --cask termlevel
```

## Install standalone `termleveld` (Remote macOS / Linux hosts)

For headless Macs or Linux servers (`x86_64` / `arm64`) that you want to connect to from Termlevel:

```sh
brew install biuld/tap/termleveld
termleveld service install
```
