class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.135"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.135/lotar-v0.18.0-next.135-macos-arm64.tar.gz"
      sha256 "6a6f9ce7b65bc2fa718ca1f23099f06354a79140cb77a2df47a4df4cfd052d9d"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.135/lotar-v0.18.0-next.135-macos-x64.tar.gz"
      sha256 "87401e2ef523398460c6ab38798b94e3e92926a2e6ec50be66e6d115cd508f82"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.135/lotar-v0.18.0-next.135-linux-musl-arm64.tar.gz"
      sha256 "1bb52dea46d9d84ac3b5029a3e5ce6cb9a81f511637c1e8308fc6a5bfe02ec27"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.135/lotar-v0.18.0-next.135-linux-musl-x64.tar.gz"
      sha256 "11c13329462b26d1cf0749570522bba4d85b86bb5e8261c7669820c14b97f3a5"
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
