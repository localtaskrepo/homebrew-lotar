class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.57"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.57/lotar-v0.18.0-next.57-macos-arm64.tar.gz"
      sha256 "88b3e9585cd9a288fe8737a89b745248d40003d411e15cb4f468748456dd23bb"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.57/lotar-v0.18.0-next.57-macos-x64.tar.gz"
      sha256 "7e467446c254125f35d757d3c2f16e8a60c8945666d68bf10ee4be43461ecac1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.57/lotar-v0.18.0-next.57-linux-musl-arm64.tar.gz"
      sha256 "6507114c8668bd82f0953e25dd01a916ee0c7baedc7145709021696e0d98c022"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.57/lotar-v0.18.0-next.57-linux-musl-x64.tar.gz"
      sha256 "71a476038e5cb9bc5f9e8e61e275eb450450813ea4ad0da52d347a1ae6b5d569"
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
