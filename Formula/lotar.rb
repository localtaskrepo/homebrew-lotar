class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.0/lotar-v0.16.0-macos-arm64.tar.gz"
      sha256 "0a9f1c19f67e278bb9b20864f2cbdfc9926a69a1cd9f5483e9f41bfe3c6f593b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.0/lotar-v0.16.0-macos-x64.tar.gz"
      sha256 "fe215685219ce30243ecda984e9546c984dd0ec721fd45051e107e9e013f1b50"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.0/lotar-v0.16.0-linux-musl-arm64.tar.gz"
      sha256 "da3983f9ad44df9a0dab85481b6336b9dd42d259db37e13737bea43ec9ebd673"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.0/lotar-v0.16.0-linux-musl-x64.tar.gz"
      sha256 "88e3fb41683642c3391f487e730623fe59a16c53b1ff9590ff50f2570e847154"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
