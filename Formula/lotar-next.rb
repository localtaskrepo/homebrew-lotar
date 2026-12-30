class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.104"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.104/lotar-v0.18.0-next.104-macos-arm64.tar.gz"
      sha256 "634ecb57f356e2788fe951923b96aef48784a3cebf087f39b0eeb1f5b9ee7a40"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.104/lotar-v0.18.0-next.104-macos-x64.tar.gz"
      sha256 "e533864e0a22ce26d323a8eef97d46511cfb37e246a7f57ee54aca98ca90321e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.104/lotar-v0.18.0-next.104-linux-musl-arm64.tar.gz"
      sha256 "55357a498c65b6fcddce84d9ee2e930c18902d98588849dce641b9d4c91b5572"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.104/lotar-v0.18.0-next.104-linux-musl-x64.tar.gz"
      sha256 "13a9d43c9f7b6b07204f3644a65c5c4c6c0c36aa2992b4e1a123f32a69ce2b2e"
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
