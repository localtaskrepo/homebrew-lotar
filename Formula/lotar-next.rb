class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.10/lotar-v0.18.0-next.10-macos-arm64.tar.gz"
      sha256 "efee76df5da103c9fddebaa5243c2a1269274161a8794dc84ab87e160b21a488"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.10/lotar-v0.18.0-next.10-macos-x64.tar.gz"
      sha256 "8ddbb116b0751b56677eead79df283ce297420c67d528c2002e1ed86ede6f81c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.10/lotar-v0.18.0-next.10-linux-musl-arm64.tar.gz"
      sha256 "00eaa7c43c4e49cca161b43b29282aadf45c20c235bf00a85582656715405337"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.10/lotar-v0.18.0-next.10-linux-musl-x64.tar.gz"
      sha256 "fd5dd14944d7807d5b6281840adcfcccd7f0277af18ae95041471796dcde9214"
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
