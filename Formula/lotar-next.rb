class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.56"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.56/lotar-v0.18.0-next.56-macos-arm64.tar.gz"
      sha256 "cf44325ccc98c878ffa6eeccc7fbbdbb89b4d8ca30ad4e3a699bed18610792f1"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.56/lotar-v0.18.0-next.56-macos-x64.tar.gz"
      sha256 "128ad54013497b05708c4a43ab249477297c47cc75b26e33e643e380d3403450"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.56/lotar-v0.18.0-next.56-linux-musl-arm64.tar.gz"
      sha256 "f81fb210fbe3d24c1ad1b84a2bf2a202b7823c836883cfba7ce16745f7f8ddc3"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.56/lotar-v0.18.0-next.56-linux-musl-x64.tar.gz"
      sha256 "904b6d328eb5e2534549b32c450b7f7db0e1b2d096f7cfc427ca38ae0cd38bf8"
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
