class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.69"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.69/lotar-v0.18.0-next.69-macos-arm64.tar.gz"
      sha256 "70bbefa42d7526e6c42d03834abb979522d3a9783e6a8cf34361145546df419d"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.69/lotar-v0.18.0-next.69-macos-x64.tar.gz"
      sha256 "d87049259fd2e70f74441c8b3b5e373f51bfd88a2463feaf7a8592d616e5818c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.69/lotar-v0.18.0-next.69-linux-musl-arm64.tar.gz"
      sha256 "edb3d2d702c0f0d77f1dbcc53061513da07f4d53aafa66f1c6bf6a4308aa281a"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.69/lotar-v0.18.0-next.69-linux-musl-x64.tar.gz"
      sha256 "cb41f1c22bf1f55e72b1bf23c6e31bfcfe9cbfbe7cec90c76bbf66ccb5779797"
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
