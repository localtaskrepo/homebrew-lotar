class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.36"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.36/lotar-v0.18.0-next.36-macos-arm64.tar.gz"
      sha256 "c2dd4825182a96f3334dc267937d038dffb791dced3cde7b1fe3359495231265"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.36/lotar-v0.18.0-next.36-macos-x64.tar.gz"
      sha256 "8e2b8aa17aa19691c311866f0972a4582a6e20ec7dc486814dc44dc1deebf335"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.36/lotar-v0.18.0-next.36-linux-musl-arm64.tar.gz"
      sha256 "ba217f88d02f27987e03b72200bcd231f6697ca500e71a53ba0d567dd952393e"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.36/lotar-v0.18.0-next.36-linux-musl-x64.tar.gz"
      sha256 "0a0b3b326ed34fb5c110ccce23346df1e32df4e38348c024f2ee0a200a75f31d"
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
