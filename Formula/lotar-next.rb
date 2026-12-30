class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.99"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.99/lotar-v0.18.0-next.99-macos-arm64.tar.gz"
      sha256 "e295dca32ede237ce2107c817836f2363838fc4fe45f9e17f26e544d5e05cf6f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.99/lotar-v0.18.0-next.99-macos-x64.tar.gz"
      sha256 "d0c8d9fd32a919fc1f298234b348d4ee9a09adf28ecd625ee3b2ed4d6b2d0ba3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.99/lotar-v0.18.0-next.99-linux-musl-arm64.tar.gz"
      sha256 "ba356cc7ef3b280f2a9d4bd5c4648794cc2eada59f59997090e53c1662659bcc"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.99/lotar-v0.18.0-next.99-linux-musl-x64.tar.gz"
      sha256 "7fb5c67aaf3f39a5417ec9464b1f97f34ca907a8bd10b8c3504130733b1509a0"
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
