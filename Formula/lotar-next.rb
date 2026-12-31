class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.124"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.124/lotar-v0.18.0-next.124-macos-arm64.tar.gz"
      sha256 "af4b2baebc274f92e26fdf55d04c35342f9489dc2e91baa28f4be15562d2c1d0"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.124/lotar-v0.18.0-next.124-macos-x64.tar.gz"
      sha256 "fc5f0b60796b59978d41eba18df64cac2f7586a09c285b672dc5fcd43a91fbdf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.124/lotar-v0.18.0-next.124-linux-musl-arm64.tar.gz"
      sha256 "ff7cbd61d4274d883263cacb8dafac7e453d31d1222cf4c25d1ef42853144cc9"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.124/lotar-v0.18.0-next.124-linux-musl-x64.tar.gz"
      sha256 "5c72725b2568ce3f8d6fde94ffb814f5b9c46f6347511c2de5865fd2aba65c91"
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
