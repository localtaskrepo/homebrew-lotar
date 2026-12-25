class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.23"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.23/lotar-v0.18.0-next.23-macos-arm64.tar.gz"
      sha256 "46b264be8c140a1f0da03f968bb8a4a9dcd805b09cb449cdb88c53fb46a56619"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.23/lotar-v0.18.0-next.23-macos-x64.tar.gz"
      sha256 "f957e6bdd94d74a7afb1921ff10dd217f69742deca198b5986658b7174e0a39a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.23/lotar-v0.18.0-next.23-linux-musl-arm64.tar.gz"
      sha256 "13beffaf4cb3fe426183c48a902de670d5c35c4ab764a59ef8ab9dda798ecaa2"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.23/lotar-v0.18.0-next.23-linux-musl-x64.tar.gz"
      sha256 "30adf455e7e4150c467d863e8a855e101fbd917d9f1cb8ac2a9511b5fa87c288"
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
