class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.60"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.60/lotar-v0.18.0-next.60-macos-arm64.tar.gz"
      sha256 "261867b4b12c9658830771808bd56359be7f1296745191bbc686fe29db8ee5b9"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.60/lotar-v0.18.0-next.60-macos-x64.tar.gz"
      sha256 "701f2231c315ac61b476316d0819e10296c1f2db67f8ce0ed2b392cb6a6f5647"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.60/lotar-v0.18.0-next.60-linux-musl-arm64.tar.gz"
      sha256 "63f118092abfef79eda36016679892fe1535ec693d35b310de25b2414fea5ecd"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.60/lotar-v0.18.0-next.60-linux-musl-x64.tar.gz"
      sha256 "ccbb95116d89edf9781c431c5cac9bc6b4c18d066833f93c33030987d11c3aec"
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
