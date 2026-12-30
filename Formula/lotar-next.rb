class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.102"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.102/lotar-v0.18.0-next.102-macos-arm64.tar.gz"
      sha256 "9181a8e62d206ef763c12738f491f6f7d8749ae3e568b19fff763efa5a1ba080"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.102/lotar-v0.18.0-next.102-macos-x64.tar.gz"
      sha256 "4c29647ee0b207b6ea49ba018c30fb7ce2cc085ea90ad5729210eda1ee6cb731"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.102/lotar-v0.18.0-next.102-linux-musl-arm64.tar.gz"
      sha256 "6174ef0b8a33b969f84bbcd19f71508236864d905613f8fadf51051e100e099b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.102/lotar-v0.18.0-next.102-linux-musl-x64.tar.gz"
      sha256 "b03a6e804e3780b931ca67f205b9b5ea1b9a8c34102eaa4b1324e32ce82080f7"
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
