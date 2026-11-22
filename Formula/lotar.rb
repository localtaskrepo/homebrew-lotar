class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.15.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.15.6/lotar-v0.15.6-macos-arm64.tar.gz"
      sha256 "7e609a97175f0acf01fa2d3bafc8775f16349e89dbf6791199465b77faeb960b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.15.6/lotar-v0.15.6-macos-x64.tar.gz"
      sha256 "f52fd33fe624e92c5e2ddf1d23a83dfd6a56fcf75e606f1115bc03fe6cc4ac6e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.15.6/lotar-v0.15.6-linux-musl-arm64.tar.gz"
      sha256 "05d18485e010d0466350578b820253db0670b2532610f6c344dfe00ef1d39639"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.15.6/lotar-v0.15.6-linux-musl-x64.tar.gz"
      sha256 "0b353721262429f19b104a59018bdb5a2bea9583148c9d1b3755af3f7fdda503"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
