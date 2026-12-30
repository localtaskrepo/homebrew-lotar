class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.109"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.109/lotar-v0.18.0-next.109-macos-arm64.tar.gz"
      sha256 "74b5edcd4812853474afba86a17b991a92b7a915226102cede26f286c08ed2d0"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.109/lotar-v0.18.0-next.109-macos-x64.tar.gz"
      sha256 "d5a754ff23d57d62ff5c91c71b237de7875096b3fe965ae668aacd35fbe3959f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.109/lotar-v0.18.0-next.109-linux-musl-arm64.tar.gz"
      sha256 "e8fcfbd71f18701c4ca3dafe87778b3c8ab6162e098b77f40c5b9128ea785882"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.109/lotar-v0.18.0-next.109-linux-musl-x64.tar.gz"
      sha256 "3d65cb93c4762e51113a87d6e7841565cd943473230d6495d2f54a819a2a2102"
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
