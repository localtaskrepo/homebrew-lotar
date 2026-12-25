class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.19"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.19/lotar-v0.18.0-next.19-macos-arm64.tar.gz"
      sha256 "fc1cc331c5a826dc02bdf5bcdbb6753069d9346add63937842b822221d7027b1"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.19/lotar-v0.18.0-next.19-macos-x64.tar.gz"
      sha256 "25b2f0160fa73c9c86b333b599dbe62e631acda5c2f2e197ed213b3b7254db6b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.19/lotar-v0.18.0-next.19-linux-musl-arm64.tar.gz"
      sha256 "5bb1ac52317b7ce09b0be5fba2d4a3ff4d61814254517b3aa4fb7cdfaff67b9c"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.19/lotar-v0.18.0-next.19-linux-musl-x64.tar.gz"
      sha256 "0229afec5cf1482d15ce07db32bec3e57a65e61044163e1c3033ac4cdb35ece6"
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
