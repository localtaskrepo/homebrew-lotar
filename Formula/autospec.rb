class Autospec < Formula
  desc "Converge markdown specs with local AI coding agent CLIs"
  homepage "https://github.com/localtaskrepo/autospec"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/autospec/releases/download/v0.3.0/autospec-v0.3.0-macos-arm64.tar.gz"
      sha256 "7046ae4a336106f54a9af517385c63c09915d2da855f92113bc654d6275a811c"
    else
      url "https://github.com/localtaskrepo/autospec/releases/download/v0.3.0/autospec-v0.3.0-macos-x64.tar.gz"
      sha256 "4016271daeca8c28e85000fc5ff3bee16de143cb5e54bba98764ab257e86f1f4"
    end
  end

  def install
    bin.install "autospec"
  end

  test do
    assert_match "autospec", shell_output("#{bin}/autospec --version")
  end
end
