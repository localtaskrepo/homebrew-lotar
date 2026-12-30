class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.98"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.98/lotar-v0.18.0-next.98-macos-arm64.tar.gz"
      sha256 "bccb62c376b516487cc2f930f54b4df7184da3618dc5085266b1fcb232b39188"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.98/lotar-v0.18.0-next.98-macos-x64.tar.gz"
      sha256 "f4132b2c23546881a340567fad078818055cde0517828816688802ce5d94c46b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.98/lotar-v0.18.0-next.98-linux-musl-arm64.tar.gz"
      sha256 "abe70bcf51b634657ad0bbd2a700ec6356327688bca19678fa142fbca425018b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.98/lotar-v0.18.0-next.98-linux-musl-x64.tar.gz"
      sha256 "13cbf812ac57f85f5530fe1632e789c6ca09057f795c6f47003d8a1065037d9a"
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
