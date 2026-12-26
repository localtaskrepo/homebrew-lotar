class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.37"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.37/lotar-v0.18.0-next.37-macos-arm64.tar.gz"
      sha256 "9392f4384edf758aefc92ee593265e1d50862246c839379d3c80b625715175de"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.37/lotar-v0.18.0-next.37-macos-x64.tar.gz"
      sha256 "165bdf7882831b4b22ca04b496ed897dd416aca2dc32369ee65f1b7cdc8952e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.37/lotar-v0.18.0-next.37-linux-musl-arm64.tar.gz"
      sha256 "e8f62076005169ff71b59c6e8178d09f9f6bdb90e3b143c54fdc0ba97b5cb679"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.37/lotar-v0.18.0-next.37-linux-musl-x64.tar.gz"
      sha256 "1317e9a101642344e077338a5ba4b2ad4e56074b120f37956757d5940325958b"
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
