class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.75"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.75/lotar-v0.18.0-next.75-macos-arm64.tar.gz"
      sha256 "21ed454773fc9c2764da3cbc334aa84191225a8db3971b8d502c006d4ab41152"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.75/lotar-v0.18.0-next.75-macos-x64.tar.gz"
      sha256 "f48994f927636c0786a55158fbec9cc8cf30838d1ea727dad26a655fcef55193"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.75/lotar-v0.18.0-next.75-linux-musl-arm64.tar.gz"
      sha256 "8427ae6823825f48c1042f09dc03bd9fc87f686418d3d3d254dedc0ff05bb4a9"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.75/lotar-v0.18.0-next.75-linux-musl-x64.tar.gz"
      sha256 "d99674831c4bcafa9769a3cb7dfe8643cb68f1dcc4ed8ef5352b9311e086c665"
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
