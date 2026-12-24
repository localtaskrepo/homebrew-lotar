class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.15/lotar-v0.18.0-next.15-macos-arm64.tar.gz"
      sha256 "f53d87fe3c4c9f3f17b97a75be73ed50337d09cc44b8e756c496deadfd912b75"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.15/lotar-v0.18.0-next.15-macos-x64.tar.gz"
      sha256 "b7ad8053523e3ba375395e4fb4153ad7e01580697bfdb66b4db57c359a3f4d62"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.15/lotar-v0.18.0-next.15-linux-musl-arm64.tar.gz"
      sha256 "bb23a7ccd2e134141bdc87555b50c564c2477bc50573989814359d3aed7d6e8f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.15/lotar-v0.18.0-next.15-linux-musl-x64.tar.gz"
      sha256 "a48add8afd2e16b9b9b39b6b5e8c9d43e97a9ed374060773608b2b7b62ae0580"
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
