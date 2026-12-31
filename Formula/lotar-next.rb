class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.115"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.115/lotar-v0.18.0-next.115-macos-arm64.tar.gz"
      sha256 "4b07e2c8aa0b8c276ad4bbb10394bd5148997835fcb69468c516fe686bef9ee1"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.115/lotar-v0.18.0-next.115-macos-x64.tar.gz"
      sha256 "edea93b9627a671fef756b7b98f8b4e880afc052ae0cf492d382faab6b2400b9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.115/lotar-v0.18.0-next.115-linux-musl-arm64.tar.gz"
      sha256 "be020bce7aa4006f6f743d522a119b6f4204de599662536ea0bcc75594633e82"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.115/lotar-v0.18.0-next.115-linux-musl-x64.tar.gz"
      sha256 "7003e83a94c4ac107624c3f53e59cbc3a7660cee751ed7cbb58368e5f83a36f1"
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
