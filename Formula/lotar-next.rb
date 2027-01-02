class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.151"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.151/lotar-v0.18.0-next.151-macos-arm64.tar.gz"
      sha256 "8010734d302c6a5ce6dc7d57432265d2a8dbb1bb90cd3f0d9279323acdac21aa"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.151/lotar-v0.18.0-next.151-macos-x64.tar.gz"
      sha256 "813ef5c6e4f0fe19e2e79814c4969d589147905fd5ef03a6f10babe13d9b2973"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.151/lotar-v0.18.0-next.151-linux-musl-arm64.tar.gz"
      sha256 "35197db7397f1e82a90f54d4a1fcf41d2c0144b9035917fd302d4e8cdf55ccd8"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.151/lotar-v0.18.0-next.151-linux-musl-x64.tar.gz"
      sha256 "65e72e468f04dcfefed0f04fa69e5b4aab07eb8fde060fa631aa4d8ba51f1f48"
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
