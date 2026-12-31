class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.116"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.116/lotar-v0.18.0-next.116-macos-arm64.tar.gz"
      sha256 "205825a876836fbcacf009130c116f565bbc14c2b2dbaf90887418fc4e9ca46e"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.116/lotar-v0.18.0-next.116-macos-x64.tar.gz"
      sha256 "601edf2f75a35af85343a98cea14553c9755dd7534596eb19dc7c1f46659021c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.116/lotar-v0.18.0-next.116-linux-musl-arm64.tar.gz"
      sha256 "2936f4fb4559bb86ea3dd501eaa3dd041e6f69d16eae25e3e2073d5238abc986"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.116/lotar-v0.18.0-next.116-linux-musl-x64.tar.gz"
      sha256 "32fcb4f77bead581620aaab0db0435018fd69b3fd442b07f40be0d14ae4c701b"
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
