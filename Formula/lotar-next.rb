class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.84"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.84/lotar-v0.18.0-next.84-macos-arm64.tar.gz"
      sha256 "275012a761752d1777937b8e9690083d510781a7a5b04b1358074c042c6f2c5a"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.84/lotar-v0.18.0-next.84-macos-x64.tar.gz"
      sha256 "5d2c4697b41b7354b21dd1b17960c80ee1175a4c398298a947d50039e078b918"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.84/lotar-v0.18.0-next.84-linux-musl-arm64.tar.gz"
      sha256 "98aae2adc2e9b19e458446e7863ec0208f2b0675d2d5f4f9cf6c15a58ee8bc9a"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.84/lotar-v0.18.0-next.84-linux-musl-x64.tar.gz"
      sha256 "a9d2f3f507d4e39ffe39a0101fdb699d69d1fac85cf3c5e30062a3317da8f9d1"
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
