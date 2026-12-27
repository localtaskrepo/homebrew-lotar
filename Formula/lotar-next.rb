class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.64"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.64/lotar-v0.18.0-next.64-macos-arm64.tar.gz"
      sha256 "df5e97326bd8082a2105698efac93989ef4265e449af31ea14ca6c80acca1401"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.64/lotar-v0.18.0-next.64-macos-x64.tar.gz"
      sha256 "37bd84a86182831d605ffccacd7eab78d2466853dbe62b7c057a52afda8b8174"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.64/lotar-v0.18.0-next.64-linux-musl-arm64.tar.gz"
      sha256 "405a68d8b9106e32499356981940a104306941a76795bc9b023ef889b6822276"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.64/lotar-v0.18.0-next.64-linux-musl-x64.tar.gz"
      sha256 "b7a87041b7c3dae51550d0588fd99e6c3067eddb6f4881985c219d78419c67f0"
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
