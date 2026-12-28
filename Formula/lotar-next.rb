class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.74"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.74/lotar-v0.18.0-next.74-macos-arm64.tar.gz"
      sha256 "01abf03ab07e01f5dd806d0fb40ba739c497011a300f1c758958484f771780c7"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.74/lotar-v0.18.0-next.74-macos-x64.tar.gz"
      sha256 "5aac6160d8609c2947620106fe7faa29cc2f666d682848c11008b9522ffc7afe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.74/lotar-v0.18.0-next.74-linux-musl-arm64.tar.gz"
      sha256 "b8b92bd41cab915d1797020eb8a4bbded46fb02c0a818056f0862ec636e96c0b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.74/lotar-v0.18.0-next.74-linux-musl-x64.tar.gz"
      sha256 "c7a9efa96ed082ccccbdb777bb8417ddf6ab624279cfeee0bc076cd6fac03e37"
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
