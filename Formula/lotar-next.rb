class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.18/lotar-v0.18.0-next.18-macos-arm64.tar.gz"
      sha256 "860f8c269338d3627e54b5a195e622fbcaa68023f83d632007d3fd0ad9ef9db0"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.18/lotar-v0.18.0-next.18-macos-x64.tar.gz"
      sha256 "8c55fa1efd5afd65f27d01203739eddd484f9bd085f6c5957eaad1f30d2ab180"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.18/lotar-v0.18.0-next.18-linux-musl-arm64.tar.gz"
      sha256 "bba1eccfeed394df8146bbf8d95067e6e8bca5bcc991c9000c228d74e1a41f77"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.18/lotar-v0.18.0-next.18-linux-musl-x64.tar.gz"
      sha256 "0d865fe060ca94653b4ed5120a96e462fb8fd6581968162f868374ba1b2ae5a2"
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
