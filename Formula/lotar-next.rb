class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.29"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.29/lotar-v0.18.0-next.29-macos-arm64.tar.gz"
      sha256 "b0d5e93f14c07eb439338447214123136171180494664d813c18bcd35e4312be"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.29/lotar-v0.18.0-next.29-macos-x64.tar.gz"
      sha256 "260e1ebe9749663d12ca26c7d8fa7e16802f94f7ae97fb7ac968d1ccfcb86da4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.29/lotar-v0.18.0-next.29-linux-musl-arm64.tar.gz"
      sha256 "3ba83f324727aa291eac0c5fb284a15f89e1d8fff46904c882eefb32c79e9ee6"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.29/lotar-v0.18.0-next.29-linux-musl-x64.tar.gz"
      sha256 "bf5add130bb467f1b18cc0ac5092a38ff946c50130715a72e43b205d556289a4"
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
