class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.70"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.70/lotar-v0.18.0-next.70-macos-arm64.tar.gz"
      sha256 "7c1878eadeccb29b493dbba95bd39befcef45fbf76f095ea157cdac42b3625a3"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.70/lotar-v0.18.0-next.70-macos-x64.tar.gz"
      sha256 "3658b43109827c4cea9ce1f7b442a12972f36c0ebeac99e5859b8c854031c2c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.70/lotar-v0.18.0-next.70-linux-musl-arm64.tar.gz"
      sha256 "a99a8bbd767694990837c129b0141f5fcc7d4c2e1dfa1e0a256665a94bc7c577"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.70/lotar-v0.18.0-next.70-linux-musl-x64.tar.gz"
      sha256 "1cc02264085fa12121a7ce99ee60b4209005eabbd245f9cebec43791270a8e1f"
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
