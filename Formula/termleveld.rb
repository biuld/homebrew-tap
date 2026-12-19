class Termleveld < Formula
  desc "Persistent gRPC terminal multiplexer and remote host daemon for Termlevel"
  homepage "https://github.com/biuld/termlevel"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-macos-arm64.tar.gz"
      sha256 "0d0fc1d0395cf254c01118d106def20917f32a73456cc777ddcd1256aa2d24c4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-linux-x86_64.tar.gz"
      sha256 "6ec302235691de963068c4a4b721dddbb6a506dd7850ea38e91a085081203836"
    end

    on_arm do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-linux-aarch64.tar.gz"
      sha256 "e89e8c1a76ae1e53837d3b8b3075cd16553adb38a5270df7b38da559e3a7d416"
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
