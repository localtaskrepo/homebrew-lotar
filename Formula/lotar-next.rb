class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.96"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.96/lotar-v0.18.0-next.96-macos-arm64.tar.gz"
      sha256 "56fc5430f489a357cb9149486ef2090102899001f43674938fcce67ca08b6557"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.96/lotar-v0.18.0-next.96-macos-x64.tar.gz"
      sha256 "632f1af7cc41360c1456a5d1ddc9b58d25362d3a10f2eead56310d257e178de0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.96/lotar-v0.18.0-next.96-linux-musl-arm64.tar.gz"
      sha256 "47b61d0494232985aaabeb2c72b5207912afa338e5ad638b864252f4824acedc"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.96/lotar-v0.18.0-next.96-linux-musl-x64.tar.gz"
      sha256 "f08953d9559384645fa475a5cad7e16ea58d800df3da7304aa72d24fc9e01ce5"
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
