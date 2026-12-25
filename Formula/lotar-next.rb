class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.34"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.34/lotar-v0.18.0-next.34-macos-arm64.tar.gz"
      sha256 "bd26eb480be7ddb5658275d1289788e673b4a42cea97a9a70e26385d3f871527"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.34/lotar-v0.18.0-next.34-macos-x64.tar.gz"
      sha256 "a61ded8e0d2faab359920cb195696c068f00504a940a908892a87d517fcbebc0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.34/lotar-v0.18.0-next.34-linux-musl-arm64.tar.gz"
      sha256 "b889c6d51c906ea537e0c04b0bbf7be1d23e4cf308416d75027b2fcad6fd2b29"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.34/lotar-v0.18.0-next.34-linux-musl-x64.tar.gz"
      sha256 "38f5ad158664f1e3b4d7e2339e25b9d009f42187dd895cbd1d816ff3a785c11e"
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
