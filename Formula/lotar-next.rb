class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.65"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.65/lotar-v0.18.0-next.65-macos-arm64.tar.gz"
      sha256 "77a16289fc00718a38f117253fc098dfcbc0748c48ac30df6db8ab6864ec23c8"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.65/lotar-v0.18.0-next.65-macos-x64.tar.gz"
      sha256 "ec50506ec9c5366f1f4350c17f12ec172782f75f0fc56b857d7c8ad9032daf89"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.65/lotar-v0.18.0-next.65-linux-musl-arm64.tar.gz"
      sha256 "0fd0352a307c00ceedcb15c29d7a75997b19d0d008b98ff3a6bbdd5944c215e3"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.65/lotar-v0.18.0-next.65-linux-musl-x64.tar.gz"
      sha256 "e04a5370e54ade8e0cd8e7466e470cc94f455e7a45e0579cdc7079004f66b2ef"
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
