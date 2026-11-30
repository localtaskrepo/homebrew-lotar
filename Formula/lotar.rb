class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.5/lotar-v0.16.5-macos-arm64.tar.gz"
      sha256 "c3df748b78483b3a2b48e46bdad4fb3f309453d8b239ab206c44499497438b31"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.5/lotar-v0.16.5-macos-x64.tar.gz"
      sha256 "f5b87c9427d1160ec5b8a1abfe243468032f2ee13ed830eb60193f877901fd97"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.5/lotar-v0.16.5-linux-musl-arm64.tar.gz"
      sha256 "db616dddb1158df2e58aa09ab4c357a39bd182e09db53c8e38dee865750b3ebe"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.5/lotar-v0.16.5-linux-musl-x64.tar.gz"
      sha256 "24fb4cf1dfa16b6460c80908d6eb293cfecf71b114896d5ac568a72997c8b25c"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
