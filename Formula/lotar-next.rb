class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.141"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.141/lotar-v0.18.0-next.141-macos-arm64.tar.gz"
      sha256 "5bd9de6a43f87d514660e4eee15eb12d124db48629dd10f8c29b416bf46988fe"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.141/lotar-v0.18.0-next.141-macos-x64.tar.gz"
      sha256 "6d6f9574862140ac601bc165b79abe97be72339ff36df4e891cca46d51cfdbc0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.141/lotar-v0.18.0-next.141-linux-musl-arm64.tar.gz"
      sha256 "debb2e131a4c9194f2ea0124b7b4146a646071d8096cbd5f3a466d4e14059c2a"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.141/lotar-v0.18.0-next.141-linux-musl-x64.tar.gz"
      sha256 "285cd974093f4c66264a8a6187411d112bb74af9b094700a6291b3495c418541"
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
