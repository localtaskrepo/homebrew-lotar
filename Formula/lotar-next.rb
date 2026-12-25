class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.33"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.33/lotar-v0.18.0-next.33-macos-arm64.tar.gz"
      sha256 "bdfcf4961e9f6170ff9fbb7284454d13c1f92b8115ef1cdbd62c1f12409896e6"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.33/lotar-v0.18.0-next.33-macos-x64.tar.gz"
      sha256 "0335db60674d04e49bf1f7380514d5ebc9f3b89f7b47527acf9d627b4186b72c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.33/lotar-v0.18.0-next.33-linux-musl-arm64.tar.gz"
      sha256 "42cd972b1ef1c68ed37081d8edbae5e4ff8d0d4a8a7a703ee54cf51f7b8b4d03"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.33/lotar-v0.18.0-next.33-linux-musl-x64.tar.gz"
      sha256 "24464e12a2888c22a1e0e30872f70b86f3a3401e73b640194744597ca71991f2"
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
