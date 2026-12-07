class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.10/lotar-v0.16.10-macos-arm64.tar.gz"
      sha256 "54c29757a8028845fda63649bc0101dfb37f4c181eaa1454d3fa9a705382773b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.10/lotar-v0.16.10-macos-x64.tar.gz"
      sha256 "4ddc51ab2f9e5214b485d53027c95c91123b7e709da489a4b893903856b6bd95"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.10/lotar-v0.16.10-linux-musl-arm64.tar.gz"
      sha256 "105e2ce860a8674066220adbee527c6488a61b3b06bbbfdbac9639c1cdf391ed"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.10/lotar-v0.16.10-linux-musl-x64.tar.gz"
      sha256 "ffeb4b957db8eb4c31de64784485a9d373db14156dc345c15d7dc2c577249ee1"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
