class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.17.0-next.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.8/lotar-v0.17.0-next.8-macos-arm64.tar.gz"
      sha256 "5258c1bf1239bbb8f079e5f71b9e164b04653d1886ad8753b8a7de64d4b36c67"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.8/lotar-v0.17.0-next.8-macos-x64.tar.gz"
      sha256 "2ca8907f32f854542f0d276c08c43c38ac86da0465b9912a69445256f981a820"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.8/lotar-v0.17.0-next.8-linux-musl-arm64.tar.gz"
      sha256 "4b63971dfe4d34c2a8d9f751440ea1666275ee0bfcf6a4bbc5c8cf55282aaabb"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.8/lotar-v0.17.0-next.8-linux-musl-x64.tar.gz"
      sha256 "33712f3747ea044aa4bb5ae81a5c470d35895101eb536988691024ddae5353a6"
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
