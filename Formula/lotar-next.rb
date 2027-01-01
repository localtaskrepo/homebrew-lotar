class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.139"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.139/lotar-v0.18.0-next.139-macos-arm64.tar.gz"
      sha256 "e29c56281b395ad1ea48c832203ca4a356a38e0003d325428f6f17c1077c0235"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.139/lotar-v0.18.0-next.139-macos-x64.tar.gz"
      sha256 "dcbbe094577bee89052a1b65e3dc800746f5aaf3580f4f37a08d572816f73ec1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.139/lotar-v0.18.0-next.139-linux-musl-arm64.tar.gz"
      sha256 "f0ba572059e6941b678e9080a37bdaf345578da1902cc9007c965df4a76cbea8"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.139/lotar-v0.18.0-next.139-linux-musl-x64.tar.gz"
      sha256 "a0ef8a5eb447e885de7ed52734486105e4f1fcbd6a0f4dd769779202bd2afd66"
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
