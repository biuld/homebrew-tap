# Homebrew Tap for Termlevel

Official Homebrew tap for [Termlevel](https://github.com/biuld/termlevel) (latest synced release: `v0.3.3`).

## Install Termlevel (macOS Apple Silicon)

```sh
brew install --cask biuld/tap/termlevel
xattr -dr com.apple.quarantine /Applications/Termlevel.app
```

This installs `Termlevel.app` into `/Applications` and links the bundled `termleveld` CLI into your `PATH`.

> **Note:** Releases are currently ad-hoc signed (not yet Apple notarized), so run `xattr -dr com.apple.quarantine /Applications/Termlevel.app` after installing or upgrading.

Upgrade later with:

```sh
brew upgrade --cask termlevel
xattr -dr com.apple.quarantine /Applications/Termlevel.app
```

## Install standalone `termleveld` (Remote macOS / Linux hosts)

For headless Macs or Linux servers (`x86_64` / `arm64`) that you want to connect to from Termlevel:

```sh
brew install biuld/tap/termleveld
termleveld service install
```

Upgrade later (preserves host identity and authorized clients):

```sh
brew upgrade termleveld
termleveld service restart
```
