class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.149"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.149/lotar-v0.18.0-next.149-macos-arm64.tar.gz"
      sha256 "8c809d777e976e19c0345fe1323b10a7c53512fe5a8a9886b9655b38054e4f44"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.149/lotar-v0.18.0-next.149-macos-x64.tar.gz"
      sha256 "54f05fcee8644299a037e140fce950a3bd47e7cd66645578e08638a6244cd6b2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.149/lotar-v0.18.0-next.149-linux-musl-arm64.tar.gz"
      sha256 "b2b0a9ae1b85ade058bb10898e8bca1670bd1840c8ee2eff8342e4ecad562555"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.149/lotar-v0.18.0-next.149-linux-musl-x64.tar.gz"
      sha256 "aed14c4ffe2cba685f384f60acbb7cbf4d0beb61867be4950b37a800de42134b"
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
