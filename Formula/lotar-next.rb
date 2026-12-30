class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.108"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.108/lotar-v0.18.0-next.108-macos-arm64.tar.gz"
      sha256 "869b8b9b7d6f0b05ff0687ed3c1a78282f4bda81439d66e89c2a28517e05650b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.108/lotar-v0.18.0-next.108-macos-x64.tar.gz"
      sha256 "8528e5b70996272dd97380a7fa8b0fd18501d9027b95648710e0093f6452aad1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.108/lotar-v0.18.0-next.108-linux-musl-arm64.tar.gz"
      sha256 "e1a89cfc86336188fa4ad0b335406d14c9561d7e6a2855342c88aec8b74faa81"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.108/lotar-v0.18.0-next.108-linux-musl-x64.tar.gz"
      sha256 "34b504dbfe40565d12dba7276b55c0b93d5587c3ea15ac83f94600c51e01fa26"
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
