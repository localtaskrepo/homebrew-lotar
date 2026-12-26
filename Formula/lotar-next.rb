class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.47"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.47/lotar-v0.18.0-next.47-macos-arm64.tar.gz"
      sha256 "6840b9c239b66f81d938afdab3db080ad73b80b79e2dac1ff612b80b3780ee7c"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.47/lotar-v0.18.0-next.47-macos-x64.tar.gz"
      sha256 "ae69676ab0d45098900ccb6ad9a84667b9efd368d7b1c57fb763662bda764a5d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.47/lotar-v0.18.0-next.47-linux-musl-arm64.tar.gz"
      sha256 "69cd5f385e0add3921654a14d0018878eb7ff79a0e922782a51a1b71ff6b6565"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.47/lotar-v0.18.0-next.47-linux-musl-x64.tar.gz"
      sha256 "390a1af9a61a2d2e4fc7bfa25a74e8e5dc5ad0deddf3d5f8be094818b5f72dfe"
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
