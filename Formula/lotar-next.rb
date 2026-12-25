class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.21"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.21/lotar-v0.18.0-next.21-macos-arm64.tar.gz"
      sha256 "11f6e72539c79905a4aa75c606649ee95d6883634bc3b9c818855a2330b84250"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.21/lotar-v0.18.0-next.21-macos-x64.tar.gz"
      sha256 "c40c6ede4542961de4229ae4bc3791ec04b275edc937786f5da8285a6dbf8da9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.21/lotar-v0.18.0-next.21-linux-musl-arm64.tar.gz"
      sha256 "e575f5d25e3178e5275cdd750e3a904f0de28a016ee1442d19dd2d593308c3bb"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.21/lotar-v0.18.0-next.21-linux-musl-x64.tar.gz"
      sha256 "1b274abab1148fefa546938bf04883d9a5e380e2f2a9885b0f6906f882df5187"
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
