class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.103"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.103/lotar-v0.18.0-next.103-macos-arm64.tar.gz"
      sha256 "0289eead48fc51fdffebf31fa740d3345b6c7c151af38ae96dd0e410e7916a46"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.103/lotar-v0.18.0-next.103-macos-x64.tar.gz"
      sha256 "4394fad27b79587220f72fb35ce0ec8de996ac8797bc1493ef60ebec16f4a1e5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.103/lotar-v0.18.0-next.103-linux-musl-arm64.tar.gz"
      sha256 "8ce4540fc7a4bc42f83c3aca99703bd84b81543afb5557636b96e655a9651ca2"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.103/lotar-v0.18.0-next.103-linux-musl-x64.tar.gz"
      sha256 "a49b6cbe0b58c86f1967e2a8d9fe4fc6ec1a8506d21db5d3650abbd02ffb1032"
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
