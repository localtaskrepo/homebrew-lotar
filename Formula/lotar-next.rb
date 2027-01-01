class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.134"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.134/lotar-v0.18.0-next.134-macos-arm64.tar.gz"
      sha256 "76994cc20de92f812955dc8c6b2aaa81398833184812b977145586f7725abd6b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.134/lotar-v0.18.0-next.134-macos-x64.tar.gz"
      sha256 "25d012526fb41f33b2ab18987019f2417e821bc66693a2cc54fa0d39088e70c3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.134/lotar-v0.18.0-next.134-linux-musl-arm64.tar.gz"
      sha256 "fdec90749d93a0a537b2602fab1c5729d6aba051638728520b02439d336d5052"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.134/lotar-v0.18.0-next.134-linux-musl-x64.tar.gz"
      sha256 "0c7df0432cd1d4df331e928239b7b79e7d7f73dbcb77302a16d9a98bd94ac619"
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
