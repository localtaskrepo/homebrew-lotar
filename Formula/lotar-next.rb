class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.17.0-next.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.7/lotar-v0.17.0-next.7-macos-arm64.tar.gz"
      sha256 "282e584a2432d9bc03823fbc44f945a2170b467ea93f5d33cf6c9d9b42a374a5"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.7/lotar-v0.17.0-next.7-macos-x64.tar.gz"
      sha256 "a3a210df735e9219b49aaa44d52d547d6b30f0fd0d4c6b4237ab89a5462d795a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.7/lotar-v0.17.0-next.7-linux-musl-arm64.tar.gz"
      sha256 "8fec63ea7f6e8313a02a3109d708939fc9272711ed75e800ecf147d429a183f3"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.7/lotar-v0.17.0-next.7-linux-musl-x64.tar.gz"
      sha256 "7ede0054c11e8f00661ed2a27ecdbaa99dea5960e59f5af676bf3def2c4848e6"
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
