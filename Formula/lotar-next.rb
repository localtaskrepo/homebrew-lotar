class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.100"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.100/lotar-v0.18.0-next.100-macos-arm64.tar.gz"
      sha256 "ade890b6e155a428462ad3a9203582d073cbb23072cf3497c9248000d963352f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.100/lotar-v0.18.0-next.100-macos-x64.tar.gz"
      sha256 "71dd261aaf73698c30db36ac911f4912ee57fe4259f263bdeb9b863b1e21595f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.100/lotar-v0.18.0-next.100-linux-musl-arm64.tar.gz"
      sha256 "846fc588a950f5a49b386bfb0b0217c786e8f6c6676ed7c2daeedf44169a76fe"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.100/lotar-v0.18.0-next.100-linux-musl-x64.tar.gz"
      sha256 "58989c626abd611dcb876bfa5b60779521a12622f6f2d2e45f4e391afc449daa"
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
