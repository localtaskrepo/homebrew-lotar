class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.154"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.154/lotar-v0.18.0-next.154-macos-arm64.tar.gz"
      sha256 "b51894d0a8fd13a24d68ca9856b5b98448ca409b6f961731ad45c2f04e48881b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.154/lotar-v0.18.0-next.154-macos-x64.tar.gz"
      sha256 "552da66d8a7430b260090acc56b045dcd55eb1ede02cfff95b993858b6c5e9bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.154/lotar-v0.18.0-next.154-linux-musl-arm64.tar.gz"
      sha256 "2303b909d2b46965bdc249a29aa7edaf6d65b1e8c7ca9be4774fe637373b1b89"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.154/lotar-v0.18.0-next.154-linux-musl-x64.tar.gz"
      sha256 "ec4a3ca8a868c1cc337d779b5fb90b46d18e8d7bbefc8ba616ec0cfa094849ab"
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
