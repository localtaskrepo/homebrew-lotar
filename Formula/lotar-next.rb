class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.17.0-next.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.5/lotar-v0.17.0-next.5-macos-arm64.tar.gz"
      sha256 "2b4e9900957416bd43da3ed636439953f56c77fe23c10af63bcb2599f8726091"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.5/lotar-v0.17.0-next.5-macos-x64.tar.gz"
      sha256 "b1ce486866fd9f2e1d3edf5611cbad6163411a749e92aae3c1f7bdb26eaa38c6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.5/lotar-v0.17.0-next.5-linux-musl-arm64.tar.gz"
      sha256 "73120ad82b15f9c6e76c7b66ecd8fb657494c74b2adb01bdf419bc02b88664e8"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.5/lotar-v0.17.0-next.5-linux-musl-x64.tar.gz"
      sha256 "4820281c4cf06c9d1a3964eba9bf950a4258061a371562b30ce57564b7ef706c"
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
