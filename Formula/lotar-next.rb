class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.66"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.66/lotar-v0.18.0-next.66-macos-arm64.tar.gz"
      sha256 "b2db94adc776d4c74a3506d94671d9e10685bae59fb8f29aee975ee0da928a03"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.66/lotar-v0.18.0-next.66-macos-x64.tar.gz"
      sha256 "ee0795b68bab6433202353608a940026359925562e94d395d53ff1ded6d55446"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.66/lotar-v0.18.0-next.66-linux-musl-arm64.tar.gz"
      sha256 "4b2867f8bb8f40e7e22fe858dfd4d7132c32bd87850492adfa5a486981d2b341"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.66/lotar-v0.18.0-next.66-linux-musl-x64.tar.gz"
      sha256 "093c3dcfcf9cbafe22b519a8d9dd19dd301b2ce118be31bdd3b763618b2375bd"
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
