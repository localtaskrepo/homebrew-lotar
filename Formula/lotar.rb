class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.2/lotar-v0.16.2-macos-arm64.tar.gz"
      sha256 "976530cf72695f3d6c5842e4f856b0fced366eab7bb8d69330d4ebd896e5b506"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.2/lotar-v0.16.2-macos-x64.tar.gz"
      sha256 "700c4c33c496c265bfbfd974e8bc5e2104f8bb53cb92277ad93854f8f1b21ce9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.2/lotar-v0.16.2-linux-musl-arm64.tar.gz"
      sha256 "b6f956b2c5ed771f4969aa872c89fb815fa3134af32e74037c24a06a0a623548"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.2/lotar-v0.16.2-linux-musl-x64.tar.gz"
      sha256 "4f62f7c7437baed05c35530c5e4a7118438f2f1bd9b7b62c900be540af0cd85c"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
