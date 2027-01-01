class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.147"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.147/lotar-v0.18.0-next.147-macos-arm64.tar.gz"
      sha256 "06f12f5b044947a51c0210afdba320ad2d1c013240c451aadbef2333d26e4324"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.147/lotar-v0.18.0-next.147-macos-x64.tar.gz"
      sha256 "f2a2c5d99ab2b2d10f9de768752e636a00f345fcffb3890a15b98a00a07a4903"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.147/lotar-v0.18.0-next.147-linux-musl-arm64.tar.gz"
      sha256 "0b75948219a2f69103513664493cea9716a92ac25f6a05b8f83ee493196784b1"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.147/lotar-v0.18.0-next.147-linux-musl-x64.tar.gz"
      sha256 "df32cd432e019d3198c6e47cde4bfe85cf570573ea40d140b7bbc2fe00bf3726"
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
