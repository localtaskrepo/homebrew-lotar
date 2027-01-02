class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.153"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.153/lotar-v0.18.0-next.153-macos-arm64.tar.gz"
      sha256 "309358dc26f0f8ebd2c59ece47cf5974d4e261589163e52e29090002de149ead"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.153/lotar-v0.18.0-next.153-macos-x64.tar.gz"
      sha256 "f939ba34b6a6a572aa71455dabace13c4313faa52f1e9a103b64ceb0a8fcce14"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.153/lotar-v0.18.0-next.153-linux-musl-arm64.tar.gz"
      sha256 "65365bda57b0279a618418139a44ba42b522009287851674403d582c48677a77"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.153/lotar-v0.18.0-next.153-linux-musl-x64.tar.gz"
      sha256 "494ca3661c9a9bacfb946fe2aec7604fa36a2ea9a1f37add85d3393d6a03dea8"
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
