class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.88"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.88/lotar-v0.18.0-next.88-macos-arm64.tar.gz"
      sha256 "ade46abab141b3adbfd524be9c02ef87337b82005163468539703e0b4021fbb8"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.88/lotar-v0.18.0-next.88-macos-x64.tar.gz"
      sha256 "3e11da899309d9bb32ef9a1d83df0f6ab99b365f8ed628ecc2f851080640e677"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.88/lotar-v0.18.0-next.88-linux-musl-arm64.tar.gz"
      sha256 "1f3ca018c0e3aee98d28ebfdc61e47ac78e84909da94afa957362596080091fc"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.88/lotar-v0.18.0-next.88-linux-musl-x64.tar.gz"
      sha256 "26bf93ab9d5dba82a1dab9cd3985feb6db8a6a0238b5dab16bf37069e9c3991e"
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
