class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.68"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.68/lotar-v0.18.0-next.68-macos-arm64.tar.gz"
      sha256 "2d909288f90e5c887ae406f3539fb272100e9412f2c0c3324e40a7cd803e1553"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.68/lotar-v0.18.0-next.68-macos-x64.tar.gz"
      sha256 "41b4f97ce8082bdbcd8359b74e5969160b65c9c0e4be23f7fc88270fe3adbeff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.68/lotar-v0.18.0-next.68-linux-musl-arm64.tar.gz"
      sha256 "049913c9ee7850478f95e9ce33c3e537ffb4c21e3e56eef5cf07758ea6d016b5"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.68/lotar-v0.18.0-next.68-linux-musl-x64.tar.gz"
      sha256 "318114c3f39f996b882fa9ce13df7bc23a36cadbe0bf69461ab9708b1f401925"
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
