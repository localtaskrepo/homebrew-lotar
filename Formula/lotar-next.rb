class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.11/lotar-v0.18.0-next.11-macos-arm64.tar.gz"
      sha256 "fbcdfa9ad4fae4d2ed5ff3ffe556d02d207510b933986825a80f240f6d971cbc"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.11/lotar-v0.18.0-next.11-macos-x64.tar.gz"
      sha256 "26eb2a512e988c87ca74f31a4cdec2036402d684d7f1f662ef08e1c06389e97a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.11/lotar-v0.18.0-next.11-linux-musl-arm64.tar.gz"
      sha256 "55d77eb9efb62b98534c72f304bc9d37d6f7e0c2f0b5746346ccd516e02d93f8"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.11/lotar-v0.18.0-next.11-linux-musl-x64.tar.gz"
      sha256 "e9953657e86b547e1c4fcfa5d4b62c8649a7795396d4acb847ac88e1497d90af"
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
