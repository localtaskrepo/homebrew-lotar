class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.131"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.131/lotar-v0.18.0-next.131-macos-arm64.tar.gz"
      sha256 "afe78ba3bd8faf5cb0d8f46be2e197d7b143b957e7252a2ac47a686dd9f636e1"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.131/lotar-v0.18.0-next.131-macos-x64.tar.gz"
      sha256 "1e246a1439c39dd85bfe92b08d6914a24136befdfbb45889b1f94960301c2b1d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.131/lotar-v0.18.0-next.131-linux-musl-arm64.tar.gz"
      sha256 "b6637c502a474707998a42e72de1bb69bd63cab4bf883c4f6d890515a898af52"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.131/lotar-v0.18.0-next.131-linux-musl-x64.tar.gz"
      sha256 "16993baa5a57beb84aa3fcfbc8a2f91d083d7f9b43f5bcca9772132b54f60de9"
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
