class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.110"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.110/lotar-v0.18.0-next.110-macos-arm64.tar.gz"
      sha256 "a44e8656218b7dc7fd8311a2f3bc6b605e5bdcff06a0dacb6f9a055eb817d4fe"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.110/lotar-v0.18.0-next.110-macos-x64.tar.gz"
      sha256 "8fba5fac8d489053f7fd4bb1234cb10ebd1a9b7d0c886ca47be6a2ee8e8f6416"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.110/lotar-v0.18.0-next.110-linux-musl-arm64.tar.gz"
      sha256 "11636a59cdcdde0226c862ed41a352912376de98c55c70269e07631edcb2ac6e"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.110/lotar-v0.18.0-next.110-linux-musl-x64.tar.gz"
      sha256 "c6d8347048f61c7f6183a6914d1f10cad7b42fa88c9d3cfa15f727861a828808"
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
