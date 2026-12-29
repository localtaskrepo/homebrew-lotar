class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.85"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.85/lotar-v0.18.0-next.85-macos-arm64.tar.gz"
      sha256 "870e58d3d4de0c6b732166d422d9bcbf1800f4d0e982431de5c475114aa51af2"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.85/lotar-v0.18.0-next.85-macos-x64.tar.gz"
      sha256 "f6834aa8cd78203999be623fea81ae3769a0bb273a27ab73d9d633b0dfb5b7b4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.85/lotar-v0.18.0-next.85-linux-musl-arm64.tar.gz"
      sha256 "95d1594b437ec4da4eb3da0ccc95c275855665b4dacf1246c6a20f9c09e59a9b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.85/lotar-v0.18.0-next.85-linux-musl-x64.tar.gz"
      sha256 "a09e88aebf950ef365d8de4cc4ee8a36f5fc776c1dc300ff15b9652f38842a82"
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
