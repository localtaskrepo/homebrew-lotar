class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.136"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.136/lotar-v0.18.0-next.136-macos-arm64.tar.gz"
      sha256 "623adecab06c7a185490252231320884cf6ef884e2c2203c449c5e646f7390a8"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.136/lotar-v0.18.0-next.136-macos-x64.tar.gz"
      sha256 "aeda7d4779b58bf10facd9bf0ed03acdf96489bbd049e6649ffd9699bbac5272"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.136/lotar-v0.18.0-next.136-linux-musl-arm64.tar.gz"
      sha256 "869e4c3502c4133ee9c753af62515e6e1071045ee4059a3092f0e2ecd73d920f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.136/lotar-v0.18.0-next.136-linux-musl-x64.tar.gz"
      sha256 "5980bbcc228061fb2358157154149f039dae8de5d8ff1ca3cd91b9326547d61c"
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
