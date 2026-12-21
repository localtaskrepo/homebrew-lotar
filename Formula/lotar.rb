class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.17.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0/lotar-v0.17.0-macos-arm64.tar.gz"
      sha256 "252aacd96b749cb55c68baff48aa4867f909ddb5d78fa18c822b9c026dd0ba9e"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0/lotar-v0.17.0-macos-x64.tar.gz"
      sha256 "0c47065afbc36793d504e5d0dcb5b065612e20b687d19a3ee56691840b32fa7c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0/lotar-v0.17.0-linux-musl-arm64.tar.gz"
      sha256 "a364e0a52715702a3e0c14f3f89fa822bb4a528f8ec294757e98db438c5dc924"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.17.0/lotar-v0.17.0-linux-musl-x64.tar.gz"
      sha256 "2ad37ee70968f90642c300dc00fafdcd4e9692bdca2c11a85dd22015b60f54dc"
    end
  end

  conflicts_with "lotar-next", because: "both install the lotar binary"

  def install
    # lotar looks for lotar-agent-wrapper in its own folder (DEV-1276).
    bin.install "lotar", "lotar-agent-wrapper"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
    assert_predicate bin/"lotar-agent-wrapper", :executable?
  end
end
