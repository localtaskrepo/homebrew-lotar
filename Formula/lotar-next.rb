class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.17/lotar-v0.18.0-next.17-macos-arm64.tar.gz"
      sha256 "feee2fc0d4c9d44be342242e225597be4d1acd97e014fc7a9625c11700ee941d"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.17/lotar-v0.18.0-next.17-macos-x64.tar.gz"
      sha256 "1de1f3516a4fdf597b66de99a749c10cefe8726d968c1a46505e95256b02d806"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.17/lotar-v0.18.0-next.17-linux-musl-arm64.tar.gz"
      sha256 "dc9f0c5326401eb1b764a98ac9b5c16f211f757a5a60ffdcd17d0faa67f4e43b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.17/lotar-v0.18.0-next.17-linux-musl-x64.tar.gz"
      sha256 "58df6dded95de50d1f6952e7998fb32a96a00f68f1cae96c017e8f5ff8e88eba"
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
