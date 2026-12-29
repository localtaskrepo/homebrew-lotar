class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.90"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.90/lotar-v0.18.0-next.90-macos-arm64.tar.gz"
      sha256 "f763982429dc2949ae90740745becc4c63fe5720b28a11f4dd84f8db821f38ad"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.90/lotar-v0.18.0-next.90-macos-x64.tar.gz"
      sha256 "0d49b9465e0e6976c6533d58ffc86847fa372d423a38cf4d016ddec79fd4aa49"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.90/lotar-v0.18.0-next.90-linux-musl-arm64.tar.gz"
      sha256 "d73b261fe8d052fa6b5cc3b02328365fbfad7441b75c509c81d9e1dad1529c55"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.90/lotar-v0.18.0-next.90-linux-musl-x64.tar.gz"
      sha256 "079fd2a99fe669fad4346346c055641863beca296bf71b528c77855fd1863871"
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
