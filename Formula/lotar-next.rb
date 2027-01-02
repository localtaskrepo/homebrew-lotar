class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.150"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.150/lotar-v0.18.0-next.150-macos-arm64.tar.gz"
      sha256 "4b5d9c4eeec80ad0f719a0b8571842b4b9ab528ada284b735980ca104d6bddfe"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.150/lotar-v0.18.0-next.150-macos-x64.tar.gz"
      sha256 "3392218bc77fb4c355c738a99c4b7694a8a8b8b1644325d4717a37bdd300e24b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.150/lotar-v0.18.0-next.150-linux-musl-arm64.tar.gz"
      sha256 "d48e51052b908436234bc3c2ee1b71f665a59ce4c69a908005c796875dba8af2"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.150/lotar-v0.18.0-next.150-linux-musl-x64.tar.gz"
      sha256 "7e2ac2ca7228641fa2aad758f03113e66e9d98720e79f135f45d9e09f4ffcc1c"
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
