class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.148"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.148/lotar-v0.18.0-next.148-macos-arm64.tar.gz"
      sha256 "911ae70d69e59bba275ef442dffab5031c034eadc140d9513e674ec69bbd1830"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.148/lotar-v0.18.0-next.148-macos-x64.tar.gz"
      sha256 "307e43d047889d1836f47c8608f2c0c2ddaf0e60446204804a482c7b72839a38"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.148/lotar-v0.18.0-next.148-linux-musl-arm64.tar.gz"
      sha256 "a6a864ddc22d7a2108c176bbd88576d5d8ec256e6d30422a0d5b65f2b445a0eb"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.148/lotar-v0.18.0-next.148-linux-musl-x64.tar.gz"
      sha256 "61ad8f108106afa750c4097313f1f523ad65b89c611bf1f9491d31a8e1c8ceb2"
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
