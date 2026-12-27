class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.51"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.51/lotar-v0.18.0-next.51-macos-arm64.tar.gz"
      sha256 "91f3dcdc67fcd659b9c67acc77a67985579623fb2e5aaead1d13e7c88228250d"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.51/lotar-v0.18.0-next.51-macos-x64.tar.gz"
      sha256 "caaac044559e5c19e51fcbe73db44a649f7f0a42262f8e451c2f7a673a226294"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.51/lotar-v0.18.0-next.51-linux-musl-arm64.tar.gz"
      sha256 "6865376528b3312bcf88ad65e7990289b60a2829f17b3759b66a34b3e417d026"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.51/lotar-v0.18.0-next.51-linux-musl-x64.tar.gz"
      sha256 "d4c391b30e584167f04fbaca2b92342e62a7d67ad25fc464737b48bb4f4277e2"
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
