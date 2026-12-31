class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.120"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.120/lotar-v0.18.0-next.120-macos-arm64.tar.gz"
      sha256 "ab2d80f678ee52e535d2da5968cf7e380182dc2b53c69b4dd78829dda4f7e2a6"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.120/lotar-v0.18.0-next.120-macos-x64.tar.gz"
      sha256 "b46c760c37e87fad2710acfead78e6425d04ceb930492e9ea15edd4bf7048abf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.120/lotar-v0.18.0-next.120-linux-musl-arm64.tar.gz"
      sha256 "3bed3ce21fed191e62c42d9bfa3c2418460be06005acaa469d07df1029e2e258"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.120/lotar-v0.18.0-next.120-linux-musl-x64.tar.gz"
      sha256 "f1e6d3b06b5524dc9ebec71888bf028cf673fa3b95ee098537f53bf7a5c23adb"
    end
  end

  conflicts_with "lotar", because: "both install the lotar binary"

  def install
    # lotar looks for lotar-agent-wrapper in its own folder (DEV-1276).
    bin.install "lotar", "lotar-agent-wrapper"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
    assert_predicate bin/"lotar-agent-wrapper", :executable?
  end
end
