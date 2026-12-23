class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.9/lotar-v0.18.0-next.9-macos-arm64.tar.gz"
      sha256 "555bfb5767bc545c9317facb5bb48960f5c820f5004988cd446ff9ae40787c1c"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.9/lotar-v0.18.0-next.9-macos-x64.tar.gz"
      sha256 "83829ab289d39b5524d6473956180a04ff1701e2de7ae98f91a3f000acb8f09d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.9/lotar-v0.18.0-next.9-linux-musl-arm64.tar.gz"
      sha256 "69ee3d998cbcb9dfd271092038535839a534d08d43b3dcb267507cc5c243f7f3"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.9/lotar-v0.18.0-next.9-linux-musl-x64.tar.gz"
      sha256 "ab12b3dccc8233bef4ccfd38fd41cd269896d9e78c31d71ff8b2771ef8fbb1ab"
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
