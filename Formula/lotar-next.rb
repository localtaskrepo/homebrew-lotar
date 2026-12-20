class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.17.0-next.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.6/lotar-v0.17.0-next.6-macos-arm64.tar.gz"
      sha256 "686d9f7df1e80030984ab2b02e6d7428bb9d682b9c68039543cd7db4f3cfe8ca"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.6/lotar-v0.17.0-next.6-macos-x64.tar.gz"
      sha256 "4749e67201dd9e0bacf8ca1c8f04780a9ba5f3ab8ed79444a263bb31167e73b0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.6/lotar-v0.17.0-next.6-linux-musl-arm64.tar.gz"
      sha256 "853899457d739652c9396e2825138131ddfad709e20b479e19b6360413d5e0a0"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.6/lotar-v0.17.0-next.6-linux-musl-x64.tar.gz"
      sha256 "ac743f93659875cbd7814bab73b1cc2b87de1908e387821f7eb0266ac468b1e5"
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
