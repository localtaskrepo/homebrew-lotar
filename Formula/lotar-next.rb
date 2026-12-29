class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.93"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.93/lotar-v0.18.0-next.93-macos-arm64.tar.gz"
      sha256 "885675ac4e3ea48b578739ca8a6fd25265bf86b7db169fcea613ef248b1d8a93"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.93/lotar-v0.18.0-next.93-macos-x64.tar.gz"
      sha256 "d390b374e77475e9a50ec79ea4ff713a7ac011ef5ed9a1926e47c6c046793a97"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.93/lotar-v0.18.0-next.93-linux-musl-arm64.tar.gz"
      sha256 "35478752472f609b042b094542ec1992bd81dd6081b025bdb0835f7fd415f272"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.93/lotar-v0.18.0-next.93-linux-musl-x64.tar.gz"
      sha256 "b857c7e8de7bbf4ade3876204e5fc76c2bcf07b52b703cc264c1bbab422fdee0"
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
