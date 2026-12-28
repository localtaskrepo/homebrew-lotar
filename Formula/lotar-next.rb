class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.79"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.79/lotar-v0.18.0-next.79-macos-arm64.tar.gz"
      sha256 "8c036f5e16d9de40059c1c53008d069beb1dfd7d63ed321c4dff38c367e269c2"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.79/lotar-v0.18.0-next.79-macos-x64.tar.gz"
      sha256 "5edff9ca85752a66a9bc48c8e3ed63863fcaff5a51808beb42e15910547a21ec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.79/lotar-v0.18.0-next.79-linux-musl-arm64.tar.gz"
      sha256 "91afa6a1c083982d10a4ef9efdce277a391a7c89eff9f3e166e3d10291dc4e67"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.79/lotar-v0.18.0-next.79-linux-musl-x64.tar.gz"
      sha256 "ecca83ef3957b2035ad9a14190f16f9f317874acbb9b2244a7a87919461dec69"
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
