class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.157"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.157/lotar-v0.18.0-next.157-macos-arm64.tar.gz"
      sha256 "ab4b8ea64e30552a3c27ff2fc9008a46cccb8add50eefb3b9ba14f05505a807c"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.157/lotar-v0.18.0-next.157-macos-x64.tar.gz"
      sha256 "dd34585df1a27da6399a9fc9446aae874c24a21cba4bfce4f4eb501be9f05a11"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.157/lotar-v0.18.0-next.157-linux-musl-arm64.tar.gz"
      sha256 "c5ab7fb2eae03d23d086354ced9cf6a5e2d0e53426915905a816a736809db55f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.157/lotar-v0.18.0-next.157-linux-musl-x64.tar.gz"
      sha256 "84de6bd8d87b4df0b0f8d6047a8aa28460aad5aea3cdf83bc2dd805895f17d5e"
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
