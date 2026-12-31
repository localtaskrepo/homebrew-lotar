class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.129"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.129/lotar-v0.18.0-next.129-macos-arm64.tar.gz"
      sha256 "87ff9bbe8b315f6d55af184a6d290b889c3954e1390c75bc5ca8794e8787df3e"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.129/lotar-v0.18.0-next.129-macos-x64.tar.gz"
      sha256 "5f2dc9adc649f81b6797a5b4dca89160ca4a3096cd29ca43b7addec575270914"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.129/lotar-v0.18.0-next.129-linux-musl-arm64.tar.gz"
      sha256 "d37ac16c7400980f2990c2d3ee2618b7c7e00dc532c6ee8ba825c6d7e3bcf1a8"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.129/lotar-v0.18.0-next.129-linux-musl-x64.tar.gz"
      sha256 "7a7908ab054929c646cc14c2f680058eeff821e3728c284a2987f1c294540e9d"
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
