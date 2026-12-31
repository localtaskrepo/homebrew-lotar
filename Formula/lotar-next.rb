class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.126"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.126/lotar-v0.18.0-next.126-macos-arm64.tar.gz"
      sha256 "72fad900b1089c91252fbef8a3c30176c952c6d0d2b4abdf8143b30fbbccc6fe"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.126/lotar-v0.18.0-next.126-macos-x64.tar.gz"
      sha256 "cb376e9093be05096f07ea46e51eed80a74186496bb72625edba2c8c0a34f02b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.126/lotar-v0.18.0-next.126-linux-musl-arm64.tar.gz"
      sha256 "58e1e843a947ff92e3660d36049b46c61ebf97324e66942e1f74bae22804a54f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.126/lotar-v0.18.0-next.126-linux-musl-x64.tar.gz"
      sha256 "1347923ba28783c08e82932469bd5a33bf32390c8d3df1e79d861229fcc31fe3"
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
