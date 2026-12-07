class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.11/lotar-v0.16.11-macos-arm64.tar.gz"
      sha256 "fc8997562088cd12cb56ccc45eddd1f6d953debde051b945edb77e75bb235f30"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.11/lotar-v0.16.11-macos-x64.tar.gz"
      sha256 "4d75d0d2f0d0e5d740a611e3f61721fd296e00f1f0139b539ead62984ef86401"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.11/lotar-v0.16.11-linux-musl-arm64.tar.gz"
      sha256 "6379fb23073ea9d3eaab2d0c0a3ce5a213b28db2f16c42f9b8bc1e6a8d191082"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.11/lotar-v0.16.11-linux-musl-x64.tar.gz"
      sha256 "6d54f3e6dac10efd9822df36342815017f8a24caf0402d0e4046d98384f17166"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
