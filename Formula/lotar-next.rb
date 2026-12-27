class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.62"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.62/lotar-v0.18.0-next.62-macos-arm64.tar.gz"
      sha256 "7d9429d60f8440ea47522c4dbff294b0976f95af5aeae2c73fb54a9208cee4b5"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.62/lotar-v0.18.0-next.62-macos-x64.tar.gz"
      sha256 "0c6596ae9443e4cf732292a59bbb10d57e77185c744cbb5aff1d55ab0386a913"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.62/lotar-v0.18.0-next.62-linux-musl-arm64.tar.gz"
      sha256 "cc3946263e33913480ba77ff90831d75a1f1e6a279691740c8e56f40522e9e65"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.62/lotar-v0.18.0-next.62-linux-musl-x64.tar.gz"
      sha256 "5d75531df3b9166b3f0e56c936e2cbdb1cce355fc37a284c82db0b08c5d6aea9"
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
