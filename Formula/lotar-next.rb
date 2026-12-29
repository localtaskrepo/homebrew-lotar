class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.94"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.94/lotar-v0.18.0-next.94-macos-arm64.tar.gz"
      sha256 "6fc9ecdf3e1ae2cf2f93d2444b6aa654e3b98acfd1df475031b999824900e930"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.94/lotar-v0.18.0-next.94-macos-x64.tar.gz"
      sha256 "5f2a4c7909ac8bec88542343610474abd4f7b7b1fffbd98a29216eae86d18659"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.94/lotar-v0.18.0-next.94-linux-musl-arm64.tar.gz"
      sha256 "27b9a944bd94de0bb09cc74e19bbf1fd6091cbe2931dc162e05dc5cf04b00778"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.94/lotar-v0.18.0-next.94-linux-musl-x64.tar.gz"
      sha256 "359b979411ac2ea02ba5f30c3a013cfb712456b89bdd44e63a9c03a2b93ac3dd"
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
