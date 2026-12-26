class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.50"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.50/lotar-v0.18.0-next.50-macos-arm64.tar.gz"
      sha256 "79bcc60f0b53fd42d4f21f92dd6144c0b407bd6d8b61272cd079e2e2639f4878"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.50/lotar-v0.18.0-next.50-macos-x64.tar.gz"
      sha256 "43e782990e7d3a6ce38754fd7881fcc5efa7181e6952c1857357ccb26eef2265"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.50/lotar-v0.18.0-next.50-linux-musl-arm64.tar.gz"
      sha256 "444152dc0ea5584b0524f02f7401f24fe016edc0fa9add6bda6312dccb35340f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.50/lotar-v0.18.0-next.50-linux-musl-x64.tar.gz"
      sha256 "7a00e077fd32c4c9e6239e1a16bb2bdc39ea58f055bddf4eac21ae958437fd54"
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
