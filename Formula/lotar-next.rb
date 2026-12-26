class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.45"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.45/lotar-v0.18.0-next.45-macos-arm64.tar.gz"
      sha256 "711c8ad6610a7e8c8f823ddfc50f1e9cb44b37fc8529b1bf457b9b922f06a72a"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.45/lotar-v0.18.0-next.45-macos-x64.tar.gz"
      sha256 "d76ca6a032f041c6704ba458e1f7fad7eac6cc4125cbafc9cef40d9851afa3c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.45/lotar-v0.18.0-next.45-linux-musl-arm64.tar.gz"
      sha256 "71dd664aa66f241441539540c934d02b43190ff609d4c5cb54613b954c5e466a"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.45/lotar-v0.18.0-next.45-linux-musl-x64.tar.gz"
      sha256 "3bc75dcbeb4db24e4b5207366a336d542929b04e4f2343a984d999cdb378263f"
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
