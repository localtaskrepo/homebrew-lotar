class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.67"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.67/lotar-v0.18.0-next.67-macos-arm64.tar.gz"
      sha256 "52e7c22b5f4c5853ae8bf39b526aafff9ca5c75a91630052d387a45317e269ed"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.67/lotar-v0.18.0-next.67-macos-x64.tar.gz"
      sha256 "2f71db4d50dba4e6a3a372baacd3d0e68401493e2e47d6d47fe561057423d04d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.67/lotar-v0.18.0-next.67-linux-musl-arm64.tar.gz"
      sha256 "ee8443c6273f67b0e1e357a5bda2f65b62f0580957515e6085758c267f10b77d"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.67/lotar-v0.18.0-next.67-linux-musl-x64.tar.gz"
      sha256 "6fe852cbd624b3fbc673a9b1f20c93404320bd04b4624d84de2a3a939220b0d5"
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
