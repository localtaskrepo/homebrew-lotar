class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.144"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.144/lotar-v0.18.0-next.144-macos-arm64.tar.gz"
      sha256 "52c3a27bc2b667e5424807bd23d269443e846c0a91d2b554c702d3e8c1cc71c4"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.144/lotar-v0.18.0-next.144-macos-x64.tar.gz"
      sha256 "d561d46bb0e23b5a73bc9bc3aee9791512919caa499c426996a1835e2ba77bc0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.144/lotar-v0.18.0-next.144-linux-musl-arm64.tar.gz"
      sha256 "49559c9b1489f8fc2ff6c1ed3b3965dd16334ac7a62015a9c482270330a1e759"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.144/lotar-v0.18.0-next.144-linux-musl-x64.tar.gz"
      sha256 "126b7570e77922851d4bbc7ea63bd1f54d5455b6288dc0ae3cfb26896b91d6da"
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
