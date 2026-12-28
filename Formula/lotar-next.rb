class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.78"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.78/lotar-v0.18.0-next.78-macos-arm64.tar.gz"
      sha256 "841a3603a7675c335bc7e920e66122731fe1dd555162ada8dbc825aa113fd7db"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.78/lotar-v0.18.0-next.78-macos-x64.tar.gz"
      sha256 "7ed5356ad9051a9848bd0a5f44c9d74fee2c01900a502f62439bd3687c9cb3c9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.78/lotar-v0.18.0-next.78-linux-musl-arm64.tar.gz"
      sha256 "31fca634b9f46b69fe95d003e03ab7788c0075dce8196845701f1c2cb03a0131"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.78/lotar-v0.18.0-next.78-linux-musl-x64.tar.gz"
      sha256 "8b907b70c4da3e41d47056bb8190792e311e78a323bfdf5c21fdc341ef4c621a"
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
