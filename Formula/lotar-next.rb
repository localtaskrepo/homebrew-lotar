class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.61"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.61/lotar-v0.18.0-next.61-macos-arm64.tar.gz"
      sha256 "d1078e262e343e33b0a7c26a31ef62b41ddb0b11838333d834d38a0b2af1915c"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.61/lotar-v0.18.0-next.61-macos-x64.tar.gz"
      sha256 "c50c6bb7f42cf543abefaede8a3e9405ff5ca73f896cf6ef3df2f3b9bec56bcc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.61/lotar-v0.18.0-next.61-linux-musl-arm64.tar.gz"
      sha256 "4a13b156c79e3e2123e71ab0197b5fa2eee6d446f53f8d60a4cb5bd38fcb0f68"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.61/lotar-v0.18.0-next.61-linux-musl-x64.tar.gz"
      sha256 "4fad2395ac2ddd43041d35f28c7c398146fbc7ce759d016ee42b1521220c0ae4"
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
