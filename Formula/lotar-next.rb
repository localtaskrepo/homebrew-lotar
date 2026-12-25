class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.24"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.24/lotar-v0.18.0-next.24-macos-arm64.tar.gz"
      sha256 "04506047ebe4a7eec37ea364a2b818033af362b064c82688914d8e684b2cd4e2"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.24/lotar-v0.18.0-next.24-macos-x64.tar.gz"
      sha256 "a0f96d4f46e8252ef23610d01f2fc815a2aaa14527fb90dca7373c5ffde35bde"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.24/lotar-v0.18.0-next.24-linux-musl-arm64.tar.gz"
      sha256 "077df4a4e5e3462a5cf57514f03ed6bee1cc311ec7aa9ec24be044fd4b9136db"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.24/lotar-v0.18.0-next.24-linux-musl-x64.tar.gz"
      sha256 "d396aa841ad3aa894e4e8ba78b8cca45f9b930cbaaa767f2db364df51a5e02d8"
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
