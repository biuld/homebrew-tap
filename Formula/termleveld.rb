class Termleveld < Formula
  desc "Persistent gRPC terminal multiplexer and remote host daemon for Termlevel"
  homepage "https://github.com/biuld/termlevel"
  version "0.3.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-macos-arm64.tar.gz"
      sha256 "36f2e0cc87d90468ace915fb51314c7edc2e390a5562db1405dcc76b93680198"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-linux-x86_64.tar.gz"
      sha256 "8c49a6f6baed8d56ca488b5be5f2e1da5aa300a8ae33f10d31209ac7e1a72a8e"
    end

    on_arm do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-linux-aarch64.tar.gz"
      sha256 "01b8c326ad01b35a62ea700eabaee2b34d5df5e686a21d63b6870395c8b808cb"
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
