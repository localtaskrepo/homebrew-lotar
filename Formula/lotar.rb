class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.3/lotar-v0.16.3-macos-arm64.tar.gz"
      sha256 "be9f75d1728efa19459fce89467850b8d4bfae9b2577489fa7da97f3a51c73b3"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.3/lotar-v0.16.3-macos-x64.tar.gz"
      sha256 "631de5902f3082e0e5ef5c89e15b5639773c867b3263f5d99f147132d1ed5702"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.3/lotar-v0.16.3-linux-musl-arm64.tar.gz"
      sha256 "2bfc8055ef1336b7160e5d77a6bb5a213c75e9dc0abf9509d4aa431042fba4f1"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.3/lotar-v0.16.3-linux-musl-x64.tar.gz"
      sha256 "f799f90525322c73519144fce381156d639e99262747c8c28b1b7cecb8e3d7c8"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
