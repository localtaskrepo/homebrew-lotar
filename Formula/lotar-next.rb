class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.138"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.138/lotar-v0.18.0-next.138-macos-arm64.tar.gz"
      sha256 "5839c5dc4b3b6084cfff70592f85a45055376b2ce295dbbf264419794aa115e3"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.138/lotar-v0.18.0-next.138-macos-x64.tar.gz"
      sha256 "b77629722d40c5b3f3cddd7428628ed564eb9a5c31dd1386bf37c6e9a2feb694"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.138/lotar-v0.18.0-next.138-linux-musl-arm64.tar.gz"
      sha256 "65d326c7ed86ab3ac2b6ecac2fe00ef43cef325845b22c6cceb8bab4a8a47454"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.138/lotar-v0.18.0-next.138-linux-musl-x64.tar.gz"
      sha256 "afe2c993e55488290f34d44dae3be852b7a7d18c6710721ac69e01f3f2b74b6c"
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
