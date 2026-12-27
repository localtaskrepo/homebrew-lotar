class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.53"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.53/lotar-v0.18.0-next.53-macos-arm64.tar.gz"
      sha256 "751a9811ca2c938d9ebe3271dfc0a629469cc5eca57d4234bf013761fd81353f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.53/lotar-v0.18.0-next.53-macos-x64.tar.gz"
      sha256 "554f6b0183b5e3e14052cbcf684fc1c9ffd3294f255dadf8c918568b8ba723cd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.53/lotar-v0.18.0-next.53-linux-musl-arm64.tar.gz"
      sha256 "05f45a728ed5c5333c3e76eb469f90dc6164e8498c48dafb9da0960da45e1d62"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.53/lotar-v0.18.0-next.53-linux-musl-x64.tar.gz"
      sha256 "9c9656d1b3014bbcd45b41c032169cb5d0f3511437549d940f19ea504cd68f97"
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
