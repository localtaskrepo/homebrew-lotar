class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.63"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.63/lotar-v0.18.0-next.63-macos-arm64.tar.gz"
      sha256 "e94a09bd8d47ab0cbd6a9b10ad16c7df8e08a7d849c3ca81127b759e7943995f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.63/lotar-v0.18.0-next.63-macos-x64.tar.gz"
      sha256 "d6835c570f2f36a6debadacc40c4aa693ed82d0e02f81b60201f473f3e25b75c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.63/lotar-v0.18.0-next.63-linux-musl-arm64.tar.gz"
      sha256 "22ec698c9368964b747e094f481abfeade402ebba11f05ed254fdf0ac1a18cd0"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.63/lotar-v0.18.0-next.63-linux-musl-x64.tar.gz"
      sha256 "d365e66530c000c631fca36d41dd56984cceea67625a2f17216cbbdf872bb5ba"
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
