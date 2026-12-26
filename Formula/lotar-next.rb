class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.48"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.48/lotar-v0.18.0-next.48-macos-arm64.tar.gz"
      sha256 "e2a757bfb86a8aab9d1626518b5b136333198ec85288a8987bd83cd058dc332e"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.48/lotar-v0.18.0-next.48-macos-x64.tar.gz"
      sha256 "f76831801fdbe08d44ace05eab16199f2495a915f5d8c9f25741eb039ddcafc9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.48/lotar-v0.18.0-next.48-linux-musl-arm64.tar.gz"
      sha256 "3431e7c87c292a044239c3c6f247ca6aa02cb6604e82f249513f01ef49740fd5"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.48/lotar-v0.18.0-next.48-linux-musl-x64.tar.gz"
      sha256 "51836dd289d17051d8c138c547c2111d3649b782206afdebd5359380268f211e"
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
