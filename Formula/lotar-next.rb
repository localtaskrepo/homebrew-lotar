class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.49"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.49/lotar-v0.18.0-next.49-macos-arm64.tar.gz"
      sha256 "72b1809600706d0aa534d94d35355033dffde3f79b5ef6e65d409f8de4599216"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.49/lotar-v0.18.0-next.49-macos-x64.tar.gz"
      sha256 "448b0c7562a904c1b0339f9b455b273ce09b3efa365929e35583630a63e3d782"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.49/lotar-v0.18.0-next.49-linux-musl-arm64.tar.gz"
      sha256 "e1d66c05f5264fec158cb7592dcbb350a3aa825a15f89437c08d6c1480845ef7"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.49/lotar-v0.18.0-next.49-linux-musl-x64.tar.gz"
      sha256 "2ca5dc3e2521ad39e6a9ee65ea097e7c03e0a93da7ea923114e94f931ae9d483"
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
