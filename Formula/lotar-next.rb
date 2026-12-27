class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.55"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.55/lotar-v0.18.0-next.55-macos-arm64.tar.gz"
      sha256 "324509a28486f37c7921e7c9f986ea991523276bbec6e45c6972f47c5de56f7f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.55/lotar-v0.18.0-next.55-macos-x64.tar.gz"
      sha256 "3c175ab2ab3dcb60aa30df83b0411a1336f53ddfebef9828dec20d9aa44a91ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.55/lotar-v0.18.0-next.55-linux-musl-arm64.tar.gz"
      sha256 "684d60508aa1045fe519034287d3784cf9a5fc2361e428812e2886503a1da51c"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.55/lotar-v0.18.0-next.55-linux-musl-x64.tar.gz"
      sha256 "ccbeee9f0125cb84f9da5eeb268c782b95933a682f5e4050a2ebf1fb003ee32d"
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
