class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.81"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.81/lotar-v0.18.0-next.81-macos-arm64.tar.gz"
      sha256 "eddfd347c6b42e440a680a0c1bafa3e573b48cdbc980e169994fd19ecc004ee4"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.81/lotar-v0.18.0-next.81-macos-x64.tar.gz"
      sha256 "5b7a6ee8b133c334bde5b8f7e699a5422f028b142f0bd25145aaa5e1ff272c16"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.81/lotar-v0.18.0-next.81-linux-musl-arm64.tar.gz"
      sha256 "2c35c243e6d3d58a471328c01f3c1ab02251a3af8f7eff10fb9cd8a8666dc632"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.81/lotar-v0.18.0-next.81-linux-musl-x64.tar.gz"
      sha256 "6b446e83c7777046b1a344cded09d4d177c80e2343f80da147af3c04efe16ebe"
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
