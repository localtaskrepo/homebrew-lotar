class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.105"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.105/lotar-v0.18.0-next.105-macos-arm64.tar.gz"
      sha256 "aac35322fe76ebcce07f4ceaf6c7bfec4b03886e806358ad7bfad0be26697cf0"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.105/lotar-v0.18.0-next.105-macos-x64.tar.gz"
      sha256 "e93d37cf48a4834a2677fd26b58887273801bf9bfde0329ad42797e5f064694d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.105/lotar-v0.18.0-next.105-linux-musl-arm64.tar.gz"
      sha256 "c5075fef3ac9f08db281c6d269423ce9cc8030a0ab5fcc0b09940c4ef5e97e1a"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.105/lotar-v0.18.0-next.105-linux-musl-x64.tar.gz"
      sha256 "8aafed29a38e3c2ff1b782e69afc36cbb98f2e193ed3d5e3dbf4edab24ff35de"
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
