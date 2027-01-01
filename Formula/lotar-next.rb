class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.132"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.132/lotar-v0.18.0-next.132-macos-arm64.tar.gz"
      sha256 "dd46cf2abcd34318f61fc3185a91e8124f305bc9a4137e3b3c814573299e71b5"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.132/lotar-v0.18.0-next.132-macos-x64.tar.gz"
      sha256 "c7535d107ec43b6f1804542c6c437567bc9af1599f50d91f4f117d8f535f7eca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.132/lotar-v0.18.0-next.132-linux-musl-arm64.tar.gz"
      sha256 "9404f1a1c3bd9824e60b5c022141bcfc4b2cbf75d0d310c6554407c12483be46"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.132/lotar-v0.18.0-next.132-linux-musl-x64.tar.gz"
      sha256 "826610604633197bbacef4277e3d835b1fc4967c9b2f6e5f38648b9604dc6ee5"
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
