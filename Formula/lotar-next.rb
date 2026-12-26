class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.46"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.46/lotar-v0.18.0-next.46-macos-arm64.tar.gz"
      sha256 "2a14180b9dc93bf5e5c6f8f8cadfaf2209a60b5411c2ba9a192b6b9af944843f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.46/lotar-v0.18.0-next.46-macos-x64.tar.gz"
      sha256 "6a5bcfbac7631fd9f27791e4b19cf0eae6bf1ef9b7df1aa9777ea8bdabb7afba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.46/lotar-v0.18.0-next.46-linux-musl-arm64.tar.gz"
      sha256 "f9c37306e29e5aa26d62d66e3c15706c0a8eabe45767a23eff96916ca1960efe"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.46/lotar-v0.18.0-next.46-linux-musl-x64.tar.gz"
      sha256 "176e14fce155cb95da6ebc0c37a68427e0047ab91947c69d52f5b73a27345d7f"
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
