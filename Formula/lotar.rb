class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.8/lotar-v0.16.8-macos-arm64.tar.gz"
      sha256 "f04e1f70a46709b6c94abb58d826a8d78d48ce08d032bb1d6f9cdb75bf66ee68"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.8/lotar-v0.16.8-macos-x64.tar.gz"
      sha256 "f3c9c7aa6f16c8e2ee37b6b4a8d48b28be1da4c1f80c512def06871e4464b036"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.8/lotar-v0.16.8-linux-musl-arm64.tar.gz"
      sha256 "8349e2886dd43ca2abcfaedcd41f2b597a085b6b4fbbc595c6217446893ff9ef"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.8/lotar-v0.16.8-linux-musl-x64.tar.gz"
      sha256 "55f31c2f2f3e41836aa5a5c2e61ab0e0854844a7446d7a2a40d4c29b44764829"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
