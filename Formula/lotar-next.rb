class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.17.0-next.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.4/lotar-v0.17.0-next.4-macos-arm64.tar.gz"
      sha256 "caed785905d21aa7a51a619cd856e0ce0b5b85c80a882a9adbe4569344d5aee3"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.4/lotar-v0.17.0-next.4-macos-x64.tar.gz"
      sha256 "131d09b8dbd953df0b196d61345cd66c63e789e3b7adf8f98d21fdce537d7103"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.4/lotar-v0.17.0-next.4-linux-musl-arm64.tar.gz"
      sha256 "1d406c2622086352702d69c88dd83a0449051fe2e2313f7e331151719613db90"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0-next.4/lotar-v0.17.0-next.4-linux-musl-x64.tar.gz"
      sha256 "99468d9fd5b0b0d919f9d0171468865eb5d9b89aa28043d893e4a168c7d20224"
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
