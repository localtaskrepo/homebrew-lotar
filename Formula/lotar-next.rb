class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.125"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.125/lotar-v0.18.0-next.125-macos-arm64.tar.gz"
      sha256 "360aa0e0d77fc6a6f6f9710a11fb0ae5cace67f2f93fe9c58aa8ad95e7435e6c"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.125/lotar-v0.18.0-next.125-macos-x64.tar.gz"
      sha256 "643575a4dc51ee7015b8613695f6f1bdcff954cff72540c0d76291c582c77e8c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.125/lotar-v0.18.0-next.125-linux-musl-arm64.tar.gz"
      sha256 "44ee75488fbfd24f0b5dcc35c0b4749889a08e7150fac3a910480e7d5d91ff09"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.125/lotar-v0.18.0-next.125-linux-musl-x64.tar.gz"
      sha256 "85b7aa36db914e709230a8cbe82d34d5b1f570bcfde731f3777976a5554015d6"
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
