class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.83"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.83/lotar-v0.18.0-next.83-macos-arm64.tar.gz"
      sha256 "6d44d41b863c4a3acd14e5eb4bfa758a25d3bbf571486716a97e5e0225939d56"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.83/lotar-v0.18.0-next.83-macos-x64.tar.gz"
      sha256 "b2d2a3926770fe4055e17bd182d1c9eb3d5b77896f1b70afc8d688f7b3d73205"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.83/lotar-v0.18.0-next.83-linux-musl-arm64.tar.gz"
      sha256 "5e4f86e6cde90f33de4c3032e52bb7978f8ad4a41dda5b5662358f214294e5a4"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.83/lotar-v0.18.0-next.83-linux-musl-x64.tar.gz"
      sha256 "f17e6512425d0b2d75cdefe75674be6b156d816fd69ad9cb4fa310b0d51f4b39"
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
