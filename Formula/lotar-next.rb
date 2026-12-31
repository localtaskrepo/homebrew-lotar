class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.122"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.122/lotar-v0.18.0-next.122-macos-arm64.tar.gz"
      sha256 "5d69d1c7f6cb55bb1bfb62e1e69188bf8c067a7d227248b5048d8c6ca36c9533"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.122/lotar-v0.18.0-next.122-macos-x64.tar.gz"
      sha256 "ac11b2bc9c93830e73c181df215ba5c21fa6336494cff376475e7aad34b832df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.122/lotar-v0.18.0-next.122-linux-musl-arm64.tar.gz"
      sha256 "79964b40e055671f1b950d7ba9c642708659792522d3dd12d3b87d047c85db24"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.122/lotar-v0.18.0-next.122-linux-musl-x64.tar.gz"
      sha256 "79925d1478d6f6744a951b49a020d351d49c5fd39292b5760e9d004492cd3d5f"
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
