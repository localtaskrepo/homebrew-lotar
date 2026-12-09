class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.13/lotar-v0.16.13-macos-arm64.tar.gz"
      sha256 "ed10f04819a5df27ae4415c1b9a2a51055e2d48ca4447e95a8626e92ce56495b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.13/lotar-v0.16.13-macos-x64.tar.gz"
      sha256 "2f785f51056721aca6d398049021d2db254b9365897342770452163722f8ee92"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.13/lotar-v0.16.13-linux-musl-arm64.tar.gz"
      sha256 "763e5927eacc6fd7e640973b11996f122036083da80064e105ee82d6cad1d269"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.13/lotar-v0.16.13-linux-musl-x64.tar.gz"
      sha256 "6832980414ee2314b6ffcf0c0ac22efab55aabadc7496beaa6a2ce36e2d71d74"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
