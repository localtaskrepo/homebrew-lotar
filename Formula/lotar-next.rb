class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.44"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.44/lotar-v0.18.0-next.44-macos-arm64.tar.gz"
      sha256 "42c200c627f0ac199982e3027e3cdfb5f2e4ac371820fd5d9146e424fcc64613"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.44/lotar-v0.18.0-next.44-macos-x64.tar.gz"
      sha256 "2b98fed2fdfbf6c2abd7286f8c1a70a8d29644c977a7b071b358fc0f19b5f933"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.44/lotar-v0.18.0-next.44-linux-musl-arm64.tar.gz"
      sha256 "5c413117d88b66a3e19baa7d447a88ee13872d1673904cbcb7d4f2c64680d61e"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.44/lotar-v0.18.0-next.44-linux-musl-x64.tar.gz"
      sha256 "3cd2712821101e0cd6fed416a2944935ce77c9a1e14799dd2419fa0388a543d9"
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
