class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.86"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.86/lotar-v0.18.0-next.86-macos-arm64.tar.gz"
      sha256 "f383786ec285612bb01216394dae9f9b58ebed44350bc51a8ec1a70ef2c1e89b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.86/lotar-v0.18.0-next.86-macos-x64.tar.gz"
      sha256 "952a69d5189cb9adab6928e235d9d9fb7612c45daa9a8d3a64a9c856c2d1232a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.86/lotar-v0.18.0-next.86-linux-musl-arm64.tar.gz"
      sha256 "30f62f60d089472a5b3d993d11d8df7189557cadb07ab9da4ee4be6cd0d60711"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.86/lotar-v0.18.0-next.86-linux-musl-x64.tar.gz"
      sha256 "b33f6059fa602d0e9f6c2a8129541afeecd5f437341d0360132ad4abab5cd1b4"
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
