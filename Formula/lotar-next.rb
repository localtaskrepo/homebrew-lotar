class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.17.0-next.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.2/lotar-v0.17.0-next.2-macos-arm64.tar.gz"
      sha256 "22add2aefb8d6acc126ed3135b01d77a82e07690ca6271da677d490a2cdf9438"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.2/lotar-v0.17.0-next.2-macos-x64.tar.gz"
      sha256 "063d20839b2a227ce74f3cf2bcd833a56e9765889b20d3c0639d25a863d17949"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.2/lotar-v0.17.0-next.2-linux-musl-arm64.tar.gz"
      sha256 "415c511c8a8ecbb4be48a38e28318539dd46a94dd09b1b355d7e8a9e7e7491fb"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.2/lotar-v0.17.0-next.2-linux-musl-x64.tar.gz"
      sha256 "17b007ff9e7b3dfe02def65862b5790221570d97f90efa8655db57b591932e39"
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
