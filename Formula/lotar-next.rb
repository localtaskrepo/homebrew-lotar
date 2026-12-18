class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.17.0-next.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.1/lotar-v0.17.0-next.1-macos-arm64.tar.gz"
      sha256 "317017a01fb88e9a2ef19a9b5fedaee832339e336ed123cf72c6e93029a91037"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.1/lotar-v0.17.0-next.1-macos-x64.tar.gz"
      sha256 "ed7a04bfeae217a2b7ec01d8b7a8885ab3bb7389c4e0fad662b6c0a23db4a562"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.1/lotar-v0.17.0-next.1-linux-musl-arm64.tar.gz"
      sha256 "80cc9ed4e90d9664f7905f6467ffdd0c3f0da364d5e02c22202a235e905f4189"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.1/lotar-v0.17.0-next.1-linux-musl-x64.tar.gz"
      sha256 "b823deb4e31f68b8fb0519918523840e73453dcd85dfe9de903a70a268723a6b"
    end
  end

  conflicts_with "lotar", because: "both install the lotar binary"

  def install
    # lotar looks for lotar-agent-wrapper in its own folder (DEV-1276).
    bin.install "lotar", "lotar-agent-wrapper"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
    assert_predicate bin/"lotar-agent-wrapper", :executable?
  end
end
