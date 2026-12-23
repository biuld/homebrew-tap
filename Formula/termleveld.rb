class Termleveld < Formula
  desc "Persistent gRPC terminal multiplexer and remote host daemon for Termlevel"
  homepage "https://github.com/biuld/termlevel"
  version "0.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-macos-arm64.tar.gz"
      sha256 "241d4b8e0b960c12904ef2ffd892cdc3f2f76dca14ce967666d2f85e6294bef8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-linux-x86_64.tar.gz"
      sha256 "4ebb2c39dbf14ebe1236542c576ba5561af6845da6938e3dbdd3a2a6097d8bfe"
    end

    on_arm do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-linux-aarch64.tar.gz"
      sha256 "f0739c4be8713a9baa2441203d46aab6f111c3f7e00c6ac28dfe404723579941"
    end
  end

  def install
    bin.install "termleveld"
    doc.install "LICENSE", "LICENSE-GHOSTTY"
  end

  def caveats
    <<~EOS
      To run termleveld as a background service and print a pairing ticket for Termlevel:
        termleveld service install

      After upgrading an existing service:
        termleveld service restart
    EOS
  end

  test do
    assert_match "termleveld #{version}", shell_output("#{bin}/termleveld --version")
  end
end
