class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.26"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.26/lotar-v0.18.0-next.26-macos-arm64.tar.gz"
      sha256 "08bd182add58145dcdf2d1a69e34ec0b149ca4371aa9bd8d8ef6872477d34a1f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.26/lotar-v0.18.0-next.26-macos-x64.tar.gz"
      sha256 "93345a344643ca1fccd29530d40327aa0fdda782b24840547611c379f7f61e4d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.26/lotar-v0.18.0-next.26-linux-musl-arm64.tar.gz"
      sha256 "1fd3f118c399457e5f68e7c12b99498a3dc1b03a87a7dcaa0fb1741e62119b20"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.26/lotar-v0.18.0-next.26-linux-musl-x64.tar.gz"
      sha256 "8eef947df86707427b2b639e754b2907b058092b3cf874d6fe6a85d4e80ec39a"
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
