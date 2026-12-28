class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.76"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.76/lotar-v0.18.0-next.76-macos-arm64.tar.gz"
      sha256 "96eb55f44444d5bc3149b76154baf631a00925eb86b93ba3cc58ff63aa7170d1"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.76/lotar-v0.18.0-next.76-macos-x64.tar.gz"
      sha256 "3602d0287ab457b918b970680cd948b22c8fc681bb04a0140dffc9e541df1d11"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.76/lotar-v0.18.0-next.76-linux-musl-arm64.tar.gz"
      sha256 "efa06995148fbbc22845d09d8146b3118623505d6d03501dfee1bea661484f1b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.76/lotar-v0.18.0-next.76-linux-musl-x64.tar.gz"
      sha256 "02a809eeca09c7122b118e56837b589164bb5a60df3163cd57184a055470ae9e"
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
