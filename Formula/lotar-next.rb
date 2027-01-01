class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.137"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.137/lotar-v0.18.0-next.137-macos-arm64.tar.gz"
      sha256 "881b5377dec65df2a53f7d9e8d7fb700bc9dc16cee0f1bb1bd050c12a053afcd"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.137/lotar-v0.18.0-next.137-macos-x64.tar.gz"
      sha256 "92c1596db81cb54af59cbd00399762c962a73ca516352dbad68bb87943d40b67"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.137/lotar-v0.18.0-next.137-linux-musl-arm64.tar.gz"
      sha256 "5b313b7b77acd8b022c093976900c5a1ced7606c894cf2fb54409668449b9854"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.137/lotar-v0.18.0-next.137-linux-musl-x64.tar.gz"
      sha256 "b05095ed5ec2a159df0e2504607be0e7203fd9f965c1d01dbfb481a8ffd703f7"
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
