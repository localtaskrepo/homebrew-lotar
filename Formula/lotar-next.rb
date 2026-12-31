class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.118"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.118/lotar-v0.18.0-next.118-macos-arm64.tar.gz"
      sha256 "406be6d97596c4233a815519250d1088ad12d452b2dd53e03e20cba2f37aca4c"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.118/lotar-v0.18.0-next.118-macos-x64.tar.gz"
      sha256 "57128181af93ea9b025007f94d078b6478df27f246af6a833f12827d5c1fe10f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.118/lotar-v0.18.0-next.118-linux-musl-arm64.tar.gz"
      sha256 "3159c7becc9b5f16e78232a2e67717692b0838884b4765ca8022ba4a776e9193"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.118/lotar-v0.18.0-next.118-linux-musl-x64.tar.gz"
      sha256 "ef7278f237c3ecc2ddb39cf0cc6fd5dd17f74418aac784d974009116bc37ce2c"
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
