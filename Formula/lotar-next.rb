class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.59"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.59/lotar-v0.18.0-next.59-macos-arm64.tar.gz"
      sha256 "ab2c7e626416a2f67f957557c0e510900a65d485bfb6d8d3d00da527f24c713a"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.59/lotar-v0.18.0-next.59-macos-x64.tar.gz"
      sha256 "1830200c1863187eee062d90f774bbc06fc3f2685bad9981daf411a4f91faec7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.59/lotar-v0.18.0-next.59-linux-musl-arm64.tar.gz"
      sha256 "bbc5b73288813a9399839c6b6921b8f677c606a27038467222a7340ab4ca42c1"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.59/lotar-v0.18.0-next.59-linux-musl-x64.tar.gz"
      sha256 "93fdf6efd6f6455c8dcfe065053f7687979d466f68c6d5d9975e74a8243557f6"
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
