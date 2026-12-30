class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.112"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.112/lotar-v0.18.0-next.112-macos-arm64.tar.gz"
      sha256 "001fa7c2f245874bf147ce6a60fd9bba97d8c5396f155cab2543554821223a75"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.112/lotar-v0.18.0-next.112-macos-x64.tar.gz"
      sha256 "2c18259b6462b7f1eb6cb6ebd0f7a2072a3a3db31eedb701be3e830d7ef2bf0b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.112/lotar-v0.18.0-next.112-linux-musl-arm64.tar.gz"
      sha256 "bcbcb441a415ff74c0cf32abd36f53e18dd96af870a36ed29435474595047f16"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.112/lotar-v0.18.0-next.112-linux-musl-x64.tar.gz"
      sha256 "7c364155daa369a1c77fc5482dc8d61ceb21219b7300aa3bbc05a583e1c6fdaf"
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
