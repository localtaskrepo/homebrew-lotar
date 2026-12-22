class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.2/lotar-v0.18.0-next.2-macos-arm64.tar.gz"
      sha256 "59646f56b4230baff16fa11f2d35f25462cfd244e30e36b1797e03345374901d"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.2/lotar-v0.18.0-next.2-macos-x64.tar.gz"
      sha256 "5c8e21a270c5a973b62a3e50aebf520c39ac339e39cc82f4c3624b4b8ee06256"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.2/lotar-v0.18.0-next.2-linux-musl-arm64.tar.gz"
      sha256 "04dbbfd7e715b4f027890e10be0048265bb5eb906db3bf8e4eb4f2f574dc2416"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.2/lotar-v0.18.0-next.2-linux-musl-x64.tar.gz"
      sha256 "c079e745377baee5f226075a59f6d5e7a62fdc95c3c56978f98f750254b1ee3c"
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
