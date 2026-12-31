class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.114"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.114/lotar-v0.18.0-next.114-macos-arm64.tar.gz"
      sha256 "c390ca3dcb3eb8afa6cc7865ecbbbd116aab83ec5c73f27716f301ec9eae65fe"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.114/lotar-v0.18.0-next.114-macos-x64.tar.gz"
      sha256 "62a60e0a3b7a5e09d7b94a868724ace7c5da4737612bb1ffda83332a71b22895"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.114/lotar-v0.18.0-next.114-linux-musl-arm64.tar.gz"
      sha256 "3b7eed726628774b6b87a65f074fffd587e2b057dd4b4cd1e92fe115c6341a3b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.114/lotar-v0.18.0-next.114-linux-musl-x64.tar.gz"
      sha256 "4fded6cb6c483e1421c77ec44c108ebac6ae595b106f7baf1cd14cb81cf81d40"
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
