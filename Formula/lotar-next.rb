class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.95"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.95/lotar-v0.18.0-next.95-macos-arm64.tar.gz"
      sha256 "2f8aa9d5ae5088a31fa7d53cb7344b4e487efe789ce3a41225837837545abad5"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.95/lotar-v0.18.0-next.95-macos-x64.tar.gz"
      sha256 "3a7b31c616432630bc273e3268f038dc1c30fce3e40fed5b2ccc012bc8694231"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.95/lotar-v0.18.0-next.95-linux-musl-arm64.tar.gz"
      sha256 "8c474f209d8a06a6e865016c38d0d9932611b5b5eb04b070d6a7c4e51f54d23e"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.95/lotar-v0.18.0-next.95-linux-musl-x64.tar.gz"
      sha256 "d4d87923bad564532f816c32bc5adb934eeb94d6284783571f78dfa0ad8419d7"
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
