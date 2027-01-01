class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.143"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.143/lotar-v0.18.0-next.143-macos-arm64.tar.gz"
      sha256 "6f026f8ebfe44039c2294e8c4464ebafadc4a252d35d9c0d793060537fed66ca"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.143/lotar-v0.18.0-next.143-macos-x64.tar.gz"
      sha256 "83e28d1743dc82f7cb90ff75f7293f2dce980d458866138008b4c4dd4f93a108"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.143/lotar-v0.18.0-next.143-linux-musl-arm64.tar.gz"
      sha256 "369d92843504d364fa5ea1e2513001d23482b0dfb8c9e4395638ae6c864c5fa2"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.143/lotar-v0.18.0-next.143-linux-musl-x64.tar.gz"
      sha256 "1a6b964d7bf1111a755d02a9483fc17fabef4ec239aa5321a9d4792a51ff0e46"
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
