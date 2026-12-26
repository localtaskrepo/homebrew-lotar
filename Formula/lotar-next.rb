class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.40"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.40/lotar-v0.18.0-next.40-macos-arm64.tar.gz"
      sha256 "32a0c90099590b2255fcd7e45513fd89916fd1a2b63b5a602dc4448132c55bb1"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.40/lotar-v0.18.0-next.40-macos-x64.tar.gz"
      sha256 "98e62f668c017ff529121f30b77713e2bb4b268959b0105665d24cce0b194da8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.40/lotar-v0.18.0-next.40-linux-musl-arm64.tar.gz"
      sha256 "879675edc6d7b46c2563611e243739eabe20805d3a4db763ca3dc31c2fbe0ec0"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.40/lotar-v0.18.0-next.40-linux-musl-x64.tar.gz"
      sha256 "cf1aaf350881d867669a3d963357d5526bad480896c5a204eb6e2d49199e5017"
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
