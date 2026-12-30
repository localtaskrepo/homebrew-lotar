class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.106"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.106/lotar-v0.18.0-next.106-macos-arm64.tar.gz"
      sha256 "f1e7d7afb0ea60e6e55050da14f9d365f3e86243969f5254abc789ad80fa3d30"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.106/lotar-v0.18.0-next.106-macos-x64.tar.gz"
      sha256 "c4d66a1d3ae0e3ab391896e975cec558a921ab1cb60f1ce298dc767dcae32f72"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.106/lotar-v0.18.0-next.106-linux-musl-arm64.tar.gz"
      sha256 "078f14fe6026f79c49f7448ccd3cf35295fb8dc2bbb6e582b16187498bf4995a"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.106/lotar-v0.18.0-next.106-linux-musl-x64.tar.gz"
      sha256 "e55f5d85c54b2c0393a52c937a3adc52c76c2982e5d860c3ff3812b535db670d"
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
