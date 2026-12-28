class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.80"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.80/lotar-v0.18.0-next.80-macos-arm64.tar.gz"
      sha256 "a4414eacb1e67656619dafee617438f9d96b1ad5dbc25014c679ce1c7c461403"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.80/lotar-v0.18.0-next.80-macos-x64.tar.gz"
      sha256 "b5f9c46b6842a5d5e2dfd1633c3879d3106268851a86f29fed8816d845a637bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.80/lotar-v0.18.0-next.80-linux-musl-arm64.tar.gz"
      sha256 "6cd73dcbe819040c9961149f8d84b6b20d415bbdd93f96ae2b8df0b02c756192"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.80/lotar-v0.18.0-next.80-linux-musl-x64.tar.gz"
      sha256 "3a87d1aa0e890eb1ff58aca0400340ae30632b0c6cb9718cdccc90d8978c2d1f"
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
