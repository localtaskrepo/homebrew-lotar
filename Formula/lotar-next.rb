class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.17.0-next.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.3/lotar-v0.17.0-next.3-macos-arm64.tar.gz"
      sha256 "8ffe917173394905484c3ddd42278a6791967bf13389a2cdb202d5769e512792"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.3/lotar-v0.17.0-next.3-macos-x64.tar.gz"
      sha256 "4c1ab3531c0647c56df8c81fbb8fea3dd6cecd0a1eda8f2f71df9aa228f4dfa3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.3/lotar-v0.17.0-next.3-linux-musl-arm64.tar.gz"
      sha256 "bbc544e53ec06fd12fb18cb4db7db038d8aa729a44df7068fab3dcdcde59e875"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.3/lotar-v0.17.0-next.3-linux-musl-x64.tar.gz"
      sha256 "07d475f7f6d76103c8583687f0791f6c752e035f6dcddc4520d2cda4818a3a10"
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
