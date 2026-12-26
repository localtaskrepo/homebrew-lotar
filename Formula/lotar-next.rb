class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.43"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.43/lotar-v0.18.0-next.43-macos-arm64.tar.gz"
      sha256 "d4a89de19ba763469b5a91d4a8c489972273968d3bdf49cde2aae452f1968c5d"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.43/lotar-v0.18.0-next.43-macos-x64.tar.gz"
      sha256 "d7b73a48ed6d3f5aa53179ff87c1b879dcce04f9d4788eb198512ebb2ea69b90"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.43/lotar-v0.18.0-next.43-linux-musl-arm64.tar.gz"
      sha256 "98842f8bef770875736f8f2bccefbab3c8f2306b25f60c4e7a182d5e49f95799"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.43/lotar-v0.18.0-next.43-linux-musl-x64.tar.gz"
      sha256 "010f2890a2f13af2b0388e9c71964ccdcb2d63cbf13841c5b93f30877d9f35f6"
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
