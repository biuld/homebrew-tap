class Termleveld < Formula
  desc "Persistent gRPC terminal multiplexer and remote host daemon for Termlevel"
  homepage "https://github.com/biuld/termlevel"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-macos-arm64.tar.gz"
      sha256 "75a196bd90bb2bc2acaa1a8a9196bf7e5bf90f37f740eab4eb1a175d7295a541"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-linux-x86_64.tar.gz"
      sha256 "e0e4c404c4c33691a2de7aa34baab4fa79b1299d1f81cf5a9f0da76ce605a1e6"
    end

    on_arm do
      url "https://github.com/biuld/termlevel/releases/download/v#{version}/termleveld-#{version}-linux-aarch64.tar.gz"
      sha256 "09bf36b689bded8e608aeaf67ed2fbfc6baddcd5d44d1d6130d7fc33161b93a9"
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
