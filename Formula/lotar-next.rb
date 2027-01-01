class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.146"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.146/lotar-v0.18.0-next.146-macos-arm64.tar.gz"
      sha256 "42c6f5afd1c2f0964005a6b7de2a8cf572a36685511d101d915da299680f1085"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.146/lotar-v0.18.0-next.146-macos-x64.tar.gz"
      sha256 "a1cc6f6419d617556dbf972ff8f14acb38c595a5f082aee1220a397628dfe036"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.146/lotar-v0.18.0-next.146-linux-musl-arm64.tar.gz"
      sha256 "0cc5c2764c0cdb0cf01d9bdf9cf28275350eeb52d26c7fab9f91a5b26e4a1989"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.146/lotar-v0.18.0-next.146-linux-musl-x64.tar.gz"
      sha256 "ded45e75ecb088811d53e3a8b4179b2121ce6837187c6f6058b4b16017bc9ccb"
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
