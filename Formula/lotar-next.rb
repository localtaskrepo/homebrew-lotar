class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.121"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.121/lotar-v0.18.0-next.121-macos-arm64.tar.gz"
      sha256 "165f14c39f6c9d4f09e48d1982d01b4f5440aeea9cd8349514c384fdb8069699"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.121/lotar-v0.18.0-next.121-macos-x64.tar.gz"
      sha256 "f70ab6950f9d701710e50c17a82da0e028a9ebe47fa0323da172db71264938f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.121/lotar-v0.18.0-next.121-linux-musl-arm64.tar.gz"
      sha256 "8dc5a419702d68d12f753194007293ba0616ece93fff9aa585824720ec037c28"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.121/lotar-v0.18.0-next.121-linux-musl-x64.tar.gz"
      sha256 "5296733953d9d28c3de1b8c53d4cafa64a1e43ea483483308bf0aa5343889c62"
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
