class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.71"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.71/lotar-v0.18.0-next.71-macos-arm64.tar.gz"
      sha256 "8ffee7de596e0e403e7e18988b70e56d680255389da332e433c418318131bcda"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.71/lotar-v0.18.0-next.71-macos-x64.tar.gz"
      sha256 "d20375e51977fff4ad71f5ff5133ba7e7b84c7f8d72b3591d2fc2244a64ef537"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.71/lotar-v0.18.0-next.71-linux-musl-arm64.tar.gz"
      sha256 "b2789784500dfa68da3cd1e65cdf606e5aad0677494c104a38ebc9d80fc61ccb"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.71/lotar-v0.18.0-next.71-linux-musl-x64.tar.gz"
      sha256 "cc17793823a56630d9e8f7565ca8d0b8de450c5d9f5c0f4a97894242ffc23842"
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
