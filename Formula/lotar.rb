class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.16/lotar-v0.16.16-macos-arm64.tar.gz"
      sha256 "e25490c45bc94eaf69fe34c26383abf2f4c35fc4e4a947ff5c628255b1dac304"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.16/lotar-v0.16.16-macos-x64.tar.gz"
      sha256 "54e3cb86ab9c1d453c24024d848dfe5e51415e0cdae19fe4a56e086fb0d1697c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.16/lotar-v0.16.16-linux-musl-arm64.tar.gz"
      sha256 "ac36c51df346dd606c465c95338b3eec6a04ffe74ccb4597eaa5f68e3629c9df"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.16/lotar-v0.16.16-linux-musl-x64.tar.gz"
      sha256 "18ff7ebfe77c95658ea5a199fccbe128a0220d00e6e7d162323a2d5af1b8f50a"
    end
  end

  def install
    # lotar looks for lotar-agent-wrapper in its own folder (DEV-1276).
    bin.install "lotar", "lotar-agent-wrapper"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
    assert_predicate bin/"lotar-agent-wrapper", :executable?
  end
end
