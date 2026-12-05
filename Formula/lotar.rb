class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.7/lotar-v0.16.7-macos-arm64.tar.gz"
      sha256 "d4a953af3627c1f98a9e3b7f30c5d304d81e7605255b8e14e9fc186aafeb8971"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.7/lotar-v0.16.7-macos-x64.tar.gz"
      sha256 "b7a6c05d1520646d0a4cd8081373b60f0966e90d4e1638d704e24b6120cb573e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.7/lotar-v0.16.7-linux-musl-arm64.tar.gz"
      sha256 "b75a03f2bc59abfff9f66b611bf628794166f92526750eac79f4813153859f4d"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.7/lotar-v0.16.7-linux-musl-x64.tar.gz"
      sha256 "01e3ea69c788ce3440e69055234e88c60843fd00c69adb7c3627653a4603dc51"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
