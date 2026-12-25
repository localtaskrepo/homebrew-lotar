class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.20"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.20/lotar-v0.18.0-next.20-macos-arm64.tar.gz"
      sha256 "ccabaf7cacaff091d44e16a0abebb846c2604a35b2226d70bb167292ac6bb888"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.20/lotar-v0.18.0-next.20-macos-x64.tar.gz"
      sha256 "213bca0fd1947fab52325c51ae91c192b9cf5e4307a4c08bb24baebcfac44008"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.20/lotar-v0.18.0-next.20-linux-musl-arm64.tar.gz"
      sha256 "ca1b14de6674964dbe049f4cc5685d3a53e018066c1e19943b7c2451a802bfe4"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.20/lotar-v0.18.0-next.20-linux-musl-x64.tar.gz"
      sha256 "73a419cdec30f17222ac3d0c1177a8b54b966d4a08d2423254cc5366c1f3c8a5"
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
