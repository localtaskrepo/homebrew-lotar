class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.35"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.35/lotar-v0.18.0-next.35-macos-arm64.tar.gz"
      sha256 "4ca4b939a34c3d5fc0bf258ba88e30cd5968910eb0c82ccaf7158f58ae7bc5b7"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.35/lotar-v0.18.0-next.35-macos-x64.tar.gz"
      sha256 "03520bfdad3aed2fa418cea7b2353202bba82a3153fc1a57386946d61c5d8e3f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.35/lotar-v0.18.0-next.35-linux-musl-arm64.tar.gz"
      sha256 "aac8fc84285bd0836fc6f7bbe5bccd6404a44e0202169536809c6d79b102d842"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.35/lotar-v0.18.0-next.35-linux-musl-x64.tar.gz"
      sha256 "e3197e6d3500caa2ab830fdd33273f5121826f5d1186b92b9f719bf223002f8a"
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
