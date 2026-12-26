class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.39"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.39/lotar-v0.18.0-next.39-macos-arm64.tar.gz"
      sha256 "f096b31c0d88192a31648c92cfe09e1e38c836db4322f599fca6c38297abe687"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.39/lotar-v0.18.0-next.39-macos-x64.tar.gz"
      sha256 "55dd99b9e8973dde1147696314d886a7d1075910929900d5881dda7989fa0da8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.39/lotar-v0.18.0-next.39-linux-musl-arm64.tar.gz"
      sha256 "96f0591661b37d38229baae95ecfbad07a1d265af22fb3129425b0ee03314c52"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.39/lotar-v0.18.0-next.39-linux-musl-x64.tar.gz"
      sha256 "e2634c09b1b0a2f911710d5b72f26a43b3c4d10f6226c40f6da64253ec62ad16"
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
