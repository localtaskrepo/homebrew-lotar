class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.156"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.156/lotar-v0.18.0-next.156-macos-arm64.tar.gz"
      sha256 "e52a003a7ecf18575e96e691795eb1de6eb9a040bea0fcba0ae1ad81325418ff"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.156/lotar-v0.18.0-next.156-macos-x64.tar.gz"
      sha256 "81817538dced026f4291e772ecd26bdbc6dcc06ea8382c3fe5ad8f1c2d164de5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.156/lotar-v0.18.0-next.156-linux-musl-arm64.tar.gz"
      sha256 "8104ce5e707a02dc333250077f419e9d3b2bd4913f378e483f6c8ce8a1559d36"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.156/lotar-v0.18.0-next.156-linux-musl-x64.tar.gz"
      sha256 "e3316387acfcd3cb5dff0c2e15767b172c861ed9395a7317b7a9aa31a00f67ba"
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
