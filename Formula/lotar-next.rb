class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.52"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.52/lotar-v0.18.0-next.52-macos-arm64.tar.gz"
      sha256 "04e62f5101850392b705f267fb0ef58873035b5da6f0f8ffe89f08720fee7be9"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.52/lotar-v0.18.0-next.52-macos-x64.tar.gz"
      sha256 "75d23ffa8038a1d80ea24a15fcf63485f7278ee2ec66c3b1d6879f776b2d92aa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.52/lotar-v0.18.0-next.52-linux-musl-arm64.tar.gz"
      sha256 "51db8c9f35c15f2c86c3e00ab6adebf0327aebb760c9f5e1277aedd1fc59942e"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.52/lotar-v0.18.0-next.52-linux-musl-x64.tar.gz"
      sha256 "4e5f3c8a76bebb1b74906049d565ed5bd0fae8ff64a5b0f937f5f17316b6bd87"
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
