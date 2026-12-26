class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.42"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.42/lotar-v0.18.0-next.42-macos-arm64.tar.gz"
      sha256 "50dc40b2f2e5fae31b1efced390f131a45b886bfbdcf01695bb68e4fc90d0163"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.42/lotar-v0.18.0-next.42-macos-x64.tar.gz"
      sha256 "d24c7c5da7fabf18cf2a61a1585869e482d0695167dc32f3b6922b99c2082a3c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.42/lotar-v0.18.0-next.42-linux-musl-arm64.tar.gz"
      sha256 "4a50caec84cf3e23dbb7148b89580c6a8b47cb33d26cb704d5744444ee49843b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.42/lotar-v0.18.0-next.42-linux-musl-x64.tar.gz"
      sha256 "04340bfbe84d253714aa830d12975f2e589e47d8157d34ce1a9d705138b6c9f8"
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
