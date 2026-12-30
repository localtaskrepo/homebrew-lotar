class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.97"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.97/lotar-v0.18.0-next.97-macos-arm64.tar.gz"
      sha256 "efcc54e0c615779b0af42378c0813e23d62b2fe3f21ea5945fd68ebbf49b5af9"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.97/lotar-v0.18.0-next.97-macos-x64.tar.gz"
      sha256 "3bc2ad86836f6c7dcb7a35b28a483a49f58720176f27adbfc5d3ed7c71995dad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.97/lotar-v0.18.0-next.97-linux-musl-arm64.tar.gz"
      sha256 "8a52ec8d4fb0e63b813d74bfc4173cf18d4b33442825124559e7c51d204c8efe"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.97/lotar-v0.18.0-next.97-linux-musl-x64.tar.gz"
      sha256 "c93f84fbe63cc736387e020e6bfc4dd4e8a3c17d7cf8d1cf940931f1fd0cb176"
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
