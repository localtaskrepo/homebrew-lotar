class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.32"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.32/lotar-v0.18.0-next.32-macos-arm64.tar.gz"
      sha256 "33385a6399b981bf4487fbd9bbd619709c24ec48a59bc3f154663d0fa35d7c01"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.32/lotar-v0.18.0-next.32-macos-x64.tar.gz"
      sha256 "28710af0fc27de5af9ee9cb1407f3b05d3e92d20178b647201720ae1f5df26ba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.32/lotar-v0.18.0-next.32-linux-musl-arm64.tar.gz"
      sha256 "0905e1e8c523f4a2c55b94157e1eb5ceecbc2026caf5257a4595dfdde6c14a9a"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.32/lotar-v0.18.0-next.32-linux-musl-x64.tar.gz"
      sha256 "d4e52f149f256fddae005f303d19c19bcae3af1b126b235b892b1687b1edf671"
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
