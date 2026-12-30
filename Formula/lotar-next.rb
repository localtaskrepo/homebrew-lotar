class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.107"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.107/lotar-v0.18.0-next.107-macos-arm64.tar.gz"
      sha256 "abaa26bb835bde842e23b58117550c6a64a1bf7fc6a9597ec1625bfa017e04f8"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.107/lotar-v0.18.0-next.107-macos-x64.tar.gz"
      sha256 "935579727802cbb32d592e7604f937430c18dab13ef1ff07d4092c13ad060f3b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.107/lotar-v0.18.0-next.107-linux-musl-arm64.tar.gz"
      sha256 "200d5ffcd826138022d301e029689714e0841e3901c94ea84081f0fd599c62a4"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.107/lotar-v0.18.0-next.107-linux-musl-x64.tar.gz"
      sha256 "deaeddb7d03694a9bafa0c3d6491312412b38e7e32c997ff1e10d7668b49330b"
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
