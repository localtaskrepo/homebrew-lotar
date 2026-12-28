class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.82"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.82/lotar-v0.18.0-next.82-macos-arm64.tar.gz"
      sha256 "960d80f047bbf6b23f5795f11ed012512eeac94f8132dba4427edb26c8f03f29"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.82/lotar-v0.18.0-next.82-macos-x64.tar.gz"
      sha256 "896b1f6fa9955bd54039961d0bc09cb2d004fdac539ec9e1f38c7829956bf790"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.82/lotar-v0.18.0-next.82-linux-musl-arm64.tar.gz"
      sha256 "f2fbd4c7d7b09685fb04861471de76fb4d964583bb9cd8cc3cf8755d3ada9617"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.82/lotar-v0.18.0-next.82-linux-musl-x64.tar.gz"
      sha256 "212a08be58c0bde590ac5ebff31b892c02876902093d6bb2652c2b995ec2ae6a"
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
