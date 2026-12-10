class Termleveld < Formula
  desc "Persistent gRPC terminal multiplexer and remote host daemon for Termlevel"
  homepage "https://github.com/biuld/termlevel"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-macos-arm64.tar.gz"
      sha256 "a0d10c83ec10722c4661389053ecfa0e04bd767397c5cdd480b1aebfd7d45f8e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-linux-x86_64.tar.gz"
      sha256 "0f0aa316ac47b78011e8633bb027b4825c1f0a3ae132965a75089957bd678935"
    end

    on_arm do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-linux-aarch64.tar.gz"
      sha256 "7392bfd4d10757e0f116a8b7e59f88b753b8d7b5707c9c9d0cb38fb4a90e4068"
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
    EOS
  end

  test do
    assert_match "termleveld #{version}", shell_output("#{bin}/termleveld --version")
  end
end
