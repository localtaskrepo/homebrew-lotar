class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.142"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.142/lotar-v0.18.0-next.142-macos-arm64.tar.gz"
      sha256 "4c182b725d5561e924b0131c7fb46383b13ee4a66500406f6f4ef5d11f7cd898"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.142/lotar-v0.18.0-next.142-macos-x64.tar.gz"
      sha256 "631a014de98c5502c5920bfdce0dec9319f6e70f40006822c7910582fc4f3ecb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.142/lotar-v0.18.0-next.142-linux-musl-arm64.tar.gz"
      sha256 "f50f6e6e6e2abb722f26bc3b35ef3a071d9ecea83165ed710bbb9cf8bee3fffa"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.142/lotar-v0.18.0-next.142-linux-musl-x64.tar.gz"
      sha256 "becf6bd45e44921f65ee54888d6eac33e7432633f7ed615a95689a44e8eb5ca1"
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
