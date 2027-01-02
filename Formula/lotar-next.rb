class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.152"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.152/lotar-v0.18.0-next.152-macos-arm64.tar.gz"
      sha256 "e668649d8644a05f4cc3133a2a9f1726f2f75356f8055a420d56138e78ad3b4d"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.152/lotar-v0.18.0-next.152-macos-x64.tar.gz"
      sha256 "2d71c41fbc5adebf02542a877f6589d7847380156b545b7abb46f0bbb9f99c29"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.152/lotar-v0.18.0-next.152-linux-musl-arm64.tar.gz"
      sha256 "73da474e810539488d6fce07cd80de778c2a9326b9457e0a65870da2f28eeabd"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.152/lotar-v0.18.0-next.152-linux-musl-x64.tar.gz"
      sha256 "32c7ebe11b7dc4b98d29a5a320d803d7c1b0c16936f57b5a4a47c9cdb761696a"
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
