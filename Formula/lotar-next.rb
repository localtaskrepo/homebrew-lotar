class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.58"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.58/lotar-v0.18.0-next.58-macos-arm64.tar.gz"
      sha256 "a387f355587060aaeb6d1a1284c38aa58b2cee502b263f9cbfdd0a20efcdfecd"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.58/lotar-v0.18.0-next.58-macos-x64.tar.gz"
      sha256 "2dc3b934b9bd01821f4d36d2032c58be749d8bb699bc5fa395c291da007e7ba3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.58/lotar-v0.18.0-next.58-linux-musl-arm64.tar.gz"
      sha256 "0874967c282d44eb0a73cdd0cba250cffb0bc5139e4b235791948d98859e2f89"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.58/lotar-v0.18.0-next.58-linux-musl-x64.tar.gz"
      sha256 "b5d240fb3d7771e654214d38a609f31bea02a998a1e35c8634f2e93b743e1fba"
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
