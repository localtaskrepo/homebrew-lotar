class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.72"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.72/lotar-v0.18.0-next.72-macos-arm64.tar.gz"
      sha256 "10c1182237fcdc3095e70fa962082e2680de39d3fddb863b2baaee429163c788"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.72/lotar-v0.18.0-next.72-macos-x64.tar.gz"
      sha256 "de2853de429806b6b339992230f8a149040fe150efc088d97bc930f2c5c58111"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.72/lotar-v0.18.0-next.72-linux-musl-arm64.tar.gz"
      sha256 "940233a91018aa569189b7762ad9d3d5d4e02a3b07e3cdf77a5aba00f989c538"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.72/lotar-v0.18.0-next.72-linux-musl-x64.tar.gz"
      sha256 "8a9f357534989ff732095d1a6f92b68fc6ea9b44737b2b9076729b2e1a9395ea"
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
