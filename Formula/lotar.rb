class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.4/lotar-v0.16.4-macos-arm64.tar.gz"
      sha256 "cb91a0ce4115e183875f13a16e2d0d80b0afa24cc880f0299855e8592b0a8aca"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.4/lotar-v0.16.4-macos-x64.tar.gz"
      sha256 "5d7fe41fb6306e5283b5f10090a38bb99bca316c6f6e76603bb884056d61b3d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.4/lotar-v0.16.4-linux-musl-arm64.tar.gz"
      sha256 "91575b4c87e544ab428f8ab74afdd4f191f61a9cf97de4498fb33e73fbdca97b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.4/lotar-v0.16.4-linux-musl-x64.tar.gz"
      sha256 "68d68fdc3886ac38b8b2cdbdc88781689a08dc5755251f30c43ab42fce5376fd"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
