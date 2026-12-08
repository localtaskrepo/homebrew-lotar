class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.12/lotar-v0.16.12-macos-arm64.tar.gz"
      sha256 "4b02c44b6ee07dd3b7185528ff37b04a9a46b2c0bb626293e4d9de6d0a8f65be"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.12/lotar-v0.16.12-macos-x64.tar.gz"
      sha256 "c4a51d64f495f1695cffd693d1faecb7ccd9da992bb57535f3885ea1ae2fc73e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.12/lotar-v0.16.12-linux-musl-arm64.tar.gz"
      sha256 "b5f397470eaf4954dd75c53716e7368e9b573494dc2aa899654f331fa0193dc6"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.12/lotar-v0.16.12-linux-musl-x64.tar.gz"
      sha256 "3a2b881d1aeee8b560af327048b7081b03664e19dd93d701def0a4fc9dac82f5"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
