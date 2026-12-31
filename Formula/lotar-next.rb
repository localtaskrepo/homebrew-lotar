class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.113"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.113/lotar-v0.18.0-next.113-macos-arm64.tar.gz"
      sha256 "baf69bafb4439a03539978694029525b2a7fa91b048bd03ac55fda0669e3178a"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.113/lotar-v0.18.0-next.113-macos-x64.tar.gz"
      sha256 "17a4dd8fe97b96790c9c226264e895d589cebbabd62da3c02a2a19d2728b3436"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.113/lotar-v0.18.0-next.113-linux-musl-arm64.tar.gz"
      sha256 "2e6003b98ae7aa6123019558e349c635e09f12e03ca8846382f2af248359dfec"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.113/lotar-v0.18.0-next.113-linux-musl-x64.tar.gz"
      sha256 "2aea3282244a439c40227375255fc4a3ca766066ad1462e41b39cf924be6b9c7"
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
