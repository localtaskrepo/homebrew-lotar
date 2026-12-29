class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.92"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.92/lotar-v0.18.0-next.92-macos-arm64.tar.gz"
      sha256 "d9a36eca312fe9aa2f2c3c977cf6d3e29a7d0ef56ea99b5368ab7fc86efd8b57"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.92/lotar-v0.18.0-next.92-macos-x64.tar.gz"
      sha256 "6c8abe87e7375173282f161a826f8820dbab5c9ffbf1e8d35d16b89fdf133ae3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.92/lotar-v0.18.0-next.92-linux-musl-arm64.tar.gz"
      sha256 "bd4335cdcc52cf04f68ca3c6786b3818b63914ade5195acf6acd3ff291a02d3b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.92/lotar-v0.18.0-next.92-linux-musl-x64.tar.gz"
      sha256 "5a75313c4d197c6b6174c6d74a2eb5dcd73612d0832a35b6e9419ab8f5aaf711"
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
