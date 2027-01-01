class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.130"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.130/lotar-v0.18.0-next.130-macos-arm64.tar.gz"
      sha256 "d942d42d69fe14754123c6d3ca85fe8f9210634fbad3d8b60ea45ab973b3b0c5"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.130/lotar-v0.18.0-next.130-macos-x64.tar.gz"
      sha256 "146f0f8697bc6c8e0ae84cfede76e7fa87f6dd3a0e138a856627f2b8d8ccd762"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.130/lotar-v0.18.0-next.130-linux-musl-arm64.tar.gz"
      sha256 "012297fa7cfce047394afc921597fdc861598185de2672edfd22ef51bd8336a3"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.130/lotar-v0.18.0-next.130-linux-musl-x64.tar.gz"
      sha256 "9b759ce508186530cd4442636190ba0b27666de93793cc55752f24c59a5522bf"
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
