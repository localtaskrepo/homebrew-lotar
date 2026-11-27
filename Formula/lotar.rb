class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.1/lotar-v0.16.1-macos-arm64.tar.gz"
      sha256 "b004f15de127d4d107823edd3b8da8c10fa3bfb98a28bc9d62993f32fc449470"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.1/lotar-v0.16.1-macos-x64.tar.gz"
      sha256 "62823a380e5b692fd9290107b25bbd3da9c6f8b5c21c328445464c0dd16e000d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.1/lotar-v0.16.1-linux-musl-arm64.tar.gz"
      sha256 "b15a880f19c48b61b4b21498905dce6548fd757d4e933c799537f98caff9bf0f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.1/lotar-v0.16.1-linux-musl-x64.tar.gz"
      sha256 "85b960420047700e4093cbc2d9a38c816f93ec0ce79f10de5e485672d947f0bd"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
