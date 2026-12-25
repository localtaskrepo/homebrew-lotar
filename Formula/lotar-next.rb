class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.28"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.28/lotar-v0.18.0-next.28-macos-arm64.tar.gz"
      sha256 "8b6162d569b40a1a176c5e92cd6619409f5d375396cc97267f7ff8c0043c73bc"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.28/lotar-v0.18.0-next.28-macos-x64.tar.gz"
      sha256 "f946b8cd450facfdcdca25d6754a6798d0cb006d48e8450e05ea95290fe51a9e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.28/lotar-v0.18.0-next.28-linux-musl-arm64.tar.gz"
      sha256 "2ef53a628f6bb04b68bade8ed6c5547326e7b32d783b23bf2549ed653adf5183"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.28/lotar-v0.18.0-next.28-linux-musl-x64.tar.gz"
      sha256 "e0b7413115203899bd143c082c398a284e03a357356a6e216accaa17982dcd2a"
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
