class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.41"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.41/lotar-v0.18.0-next.41-macos-arm64.tar.gz"
      sha256 "5c947f4e57f8e3645e5e762fb5609ee568bd8fd6367d7b5d2982c2d4a73c160a"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.41/lotar-v0.18.0-next.41-macos-x64.tar.gz"
      sha256 "5e5c3dda2bb23f892313a670f5ca96fd168b3114a450aa8a83f0add90f694b23"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.41/lotar-v0.18.0-next.41-linux-musl-arm64.tar.gz"
      sha256 "668895e55febe50be08b060937b283ab89598e663c97c62576ccdce852d0592e"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.41/lotar-v0.18.0-next.41-linux-musl-x64.tar.gz"
      sha256 "71d7694f2dcc9e71c9c5ee0de49773b7954d69fb64da2929623b829e443554a0"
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
