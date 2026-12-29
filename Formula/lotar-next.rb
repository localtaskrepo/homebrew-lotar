class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.87"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.87/lotar-v0.18.0-next.87-macos-arm64.tar.gz"
      sha256 "083b407e782d9e8098bb0b3d94bbba2aaa5b5145d3798f98e35ccd019d10fce3"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.87/lotar-v0.18.0-next.87-macos-x64.tar.gz"
      sha256 "ab3a63a382522f492790fb5d135998a99777736e68946542dcaf0aab53a4fa63"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.87/lotar-v0.18.0-next.87-linux-musl-arm64.tar.gz"
      sha256 "52bd7e7bb662febcdb934e7e3a581fbdca2bfad41fc3e6a1210543865d2236b8"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.87/lotar-v0.18.0-next.87-linux-musl-x64.tar.gz"
      sha256 "de2352400b84a159aa1a98833425af61fd15c655177261497ece401a6978d33b"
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
