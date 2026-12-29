class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.89"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.89/lotar-v0.18.0-next.89-macos-arm64.tar.gz"
      sha256 "9d7d1423fb2fcd90b7c0b03bbdb28aefe6ba065e22e79fe82da24e67d8242de2"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.89/lotar-v0.18.0-next.89-macos-x64.tar.gz"
      sha256 "411e8df92c964a9299aa69c9b607a2509ce14b8b8112c32e9c380e4bb1224caa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.89/lotar-v0.18.0-next.89-linux-musl-arm64.tar.gz"
      sha256 "0178b0d18747f3332fd99bdaa98e0d6ea31f20dccbf288dd8c2137a8b3fcdb41"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.89/lotar-v0.18.0-next.89-linux-musl-x64.tar.gz"
      sha256 "473f1d113531dee1c2c347c5ef6aa78be726d0dcf2ed102a76171cc50df63bcf"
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
