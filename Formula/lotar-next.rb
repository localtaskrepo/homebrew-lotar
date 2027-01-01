class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.133"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.133/lotar-v0.18.0-next.133-macos-arm64.tar.gz"
      sha256 "5b3c123f7f075b5300744d799c56ac7eefcfbce35ed78dc3c7f2f7eb77862dec"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.133/lotar-v0.18.0-next.133-macos-x64.tar.gz"
      sha256 "181e12b21e080e7b14fdcb60b6ad51bda060c7835021e4827ef55b032b8485c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.133/lotar-v0.18.0-next.133-linux-musl-arm64.tar.gz"
      sha256 "d8b1290299f6bf76d42d954f36cb30a8f801226be4ae6b848849f8586a853da1"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.133/lotar-v0.18.0-next.133-linux-musl-x64.tar.gz"
      sha256 "baf7374b0fc36e80e53a04a9c98f26d9384a85269481fe2bf6870a69ad6d1916"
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
