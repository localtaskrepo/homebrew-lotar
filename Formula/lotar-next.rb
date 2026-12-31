class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.127"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.127/lotar-v0.18.0-next.127-macos-arm64.tar.gz"
      sha256 "3934b062aa6907eca2e47c9bc57f0bedaf98a1ccb5c33df9ff8a3a5b6171a9ea"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.127/lotar-v0.18.0-next.127-macos-x64.tar.gz"
      sha256 "2aea080d2717e4316710865cc71d980ac5e4976d672e13c3cd2930a64b0bd656"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.127/lotar-v0.18.0-next.127-linux-musl-arm64.tar.gz"
      sha256 "a9fc76f96a532f3c4317437edda4c9925b9bb0905b62df049564fdacf59a16f9"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.127/lotar-v0.18.0-next.127-linux-musl-x64.tar.gz"
      sha256 "acd71030e7fba32d01f40e4bce9163e6923c2448ef897bbbd98e276a43d1d506"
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
