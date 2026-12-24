class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.14/lotar-v0.18.0-next.14-macos-arm64.tar.gz"
      sha256 "7bf4b9112262c2fcd03fdd5539be89efb648d083061f5ebfdccfe8af48778a31"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.14/lotar-v0.18.0-next.14-macos-x64.tar.gz"
      sha256 "04a42ecfe82166575849ee4a0c6aa076a4cf732c5a0819ad493dd32c5f3a709c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.14/lotar-v0.18.0-next.14-linux-musl-arm64.tar.gz"
      sha256 "cbb290df08435efff65a96dfe804ae2b1bd58607581f67970b15701a176ead9f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.14/lotar-v0.18.0-next.14-linux-musl-x64.tar.gz"
      sha256 "ff01aaabf19fcc8dd6aaf485347ad520291fcac5a0a274208c12603555767835"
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
