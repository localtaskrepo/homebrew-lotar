class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.123"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.123/lotar-v0.18.0-next.123-macos-arm64.tar.gz"
      sha256 "eaf3595edc307405ea043265e787b0e78c1a61c4af465eccecbcc15299a4cb97"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.123/lotar-v0.18.0-next.123-macos-x64.tar.gz"
      sha256 "1756a12dcd7f799314b4230893f566242ee8bb580bca2f99aac1ac0f62bf9f73"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.123/lotar-v0.18.0-next.123-linux-musl-arm64.tar.gz"
      sha256 "067ed5d8bf84d3f51125b5188fac87f47f1a3dcab201d7aed5ec2f05bed50acd"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.123/lotar-v0.18.0-next.123-linux-musl-x64.tar.gz"
      sha256 "505479e10c9ff6888ffe2d04e2d237c6712688411ed318e1def5eeab85d26683"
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
