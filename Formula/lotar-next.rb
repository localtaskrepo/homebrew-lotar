class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.101"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.101/lotar-v0.18.0-next.101-macos-arm64.tar.gz"
      sha256 "1b45b52c46b81f9fb52cc2f2aee0f98baf3e36ae287c9eec6845344d1398e8eb"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.101/lotar-v0.18.0-next.101-macos-x64.tar.gz"
      sha256 "1824920416173a0036d1573e408a4858f97f81856ced2394f5930e4e1d1fe3ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.101/lotar-v0.18.0-next.101-linux-musl-arm64.tar.gz"
      sha256 "958128c34eca4cc2966a27aa6808db95f742c4136563ca56b30fce3429261062"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.101/lotar-v0.18.0-next.101-linux-musl-x64.tar.gz"
      sha256 "43ceb2bb03ac0b1b1d5704c3b0443efff9b7b857a1032908b5da4ec082d7e66d"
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
