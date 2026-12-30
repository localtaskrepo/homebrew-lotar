class Harnessmux < Formula
  desc "Run coding-agent CLI sessions over the Agent Client Protocol"
  homepage "https://github.com/localtaskrepo/harnessmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/localtaskrepo/harnessmux/releases/download/v0.7.0/harnessmux-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "80edf91c6f4cbaa79a85bdaba0d7822fe7e81584acce94ddc3d60d82398bd0ba"
    end
    on_intel do
      url "https://github.com/localtaskrepo/harnessmux/releases/download/v0.7.0/harnessmux-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "38a377999ea3794b909e3476cd5b765495d39967fc0b1322a59ef8ed6e7e25e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/localtaskrepo/harnessmux/releases/download/v0.7.0/harnessmux-v0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6d19469bb53313d7d90f19d1c2be8ea4b464698fffc0d5fd44897ca18f16c5f4"
    end
    on_intel do
      url "https://github.com/localtaskrepo/harnessmux/releases/download/v0.7.0/harnessmux-v0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "32711c6842fd121b4caed6bf3c34737bba6727525a3708644692736a21d1cf5c"
    end
  end

  def install
    bin.install "harnessmux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/harnessmux --version")
  end
end
