class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.54"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.54/lotar-v0.18.0-next.54-macos-arm64.tar.gz"
      sha256 "e0a9c3cd8a3b5a656284959c0c750355173f38f7011d4aff628ae988622c4ea2"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.54/lotar-v0.18.0-next.54-macos-x64.tar.gz"
      sha256 "851d945d255c3e2d4578a8c72e35e9c356199008307150b12e54cf60c078b2a4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.54/lotar-v0.18.0-next.54-linux-musl-arm64.tar.gz"
      sha256 "8c2ccfd4a30e5f5de3abe826cc19df6999ab4aa4900299f2cf4ead7aed4834e8"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.54/lotar-v0.18.0-next.54-linux-musl-x64.tar.gz"
      sha256 "0cac2e2e74e3894604f7b0fa7a4b180e42305ebcedaac3601ad196e200412b21"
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
