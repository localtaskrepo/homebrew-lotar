class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.145"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.145/lotar-v0.18.0-next.145-macos-arm64.tar.gz"
      sha256 "d503cf67cc7eb795d442ae2f357e203e4b6e64b170d06dff6b9bfea355ad98f2"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.145/lotar-v0.18.0-next.145-macos-x64.tar.gz"
      sha256 "16790c9dd32e53972f6be2220ab669ccaf899389960e4fa524424151c3da8900"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.145/lotar-v0.18.0-next.145-linux-musl-arm64.tar.gz"
      sha256 "4b25dd1f8053b23dedfcda20ac4c29ba378a0f6e343ca7c4d906e3bb842fb79f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.145/lotar-v0.18.0-next.145-linux-musl-x64.tar.gz"
      sha256 "534c09cf726f5576b97c6a2948cbc130810310bbc00bd4ef857dc5364f4a8cca"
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
