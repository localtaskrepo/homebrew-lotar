class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.6/lotar-v0.16.6-macos-arm64.tar.gz"
      sha256 "1b0019e4bce8a324b5d1a3233fcf9c1905ef0d91cc52b5f4d67af15f8609c37c"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.6/lotar-v0.16.6-macos-x64.tar.gz"
      sha256 "9a17e4a60b2039280d33f3982ff121bfd29528f44f6889bb7417155ad771246a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.6/lotar-v0.16.6-linux-musl-arm64.tar.gz"
      sha256 "89d342a0716066a61ad83ae48e0c7d55d8549cd60a638417ebb24af8a2cb3152"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.6/lotar-v0.16.6-linux-musl-x64.tar.gz"
      sha256 "5dda18e99d9f79b750fc83c32cc25ad9a0689e0bc9a6af8ac4acf4aa264fe6b0"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
