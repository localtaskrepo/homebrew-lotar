class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.9/lotar-v0.16.9-macos-arm64.tar.gz"
      sha256 "4a7a56afef3a6709be4f0789ee69f779e32268c388e9bd05d03fc393be0ecf0d"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.9/lotar-v0.16.9-macos-x64.tar.gz"
      sha256 "e6172e0a26df69e8c15b0fce5aa1e494e75d5fa7fbe41502269569db8bac5d2d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.9/lotar-v0.16.9-linux-musl-arm64.tar.gz"
      sha256 "9a2f1da3bd90f74f0089aa348eaa0594fea46d14433f929e96cdc2419bf3e832"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.9/lotar-v0.16.9-linux-musl-x64.tar.gz"
      sha256 "c0831cb52f48042542c5fa45fe871a4b1020b79720d2006e223a417293be87ea"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
