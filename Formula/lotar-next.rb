class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.155"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.155/lotar-v0.18.0-next.155-macos-arm64.tar.gz"
      sha256 "0a8e4b7bc4b8c0d0cf90824a4bf36b91c2a3f53e35d3017368e13edae236b2e6"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.155/lotar-v0.18.0-next.155-macos-x64.tar.gz"
      sha256 "b9dcc0f4d3fe9a65fff4f5f9f54e0af404ea838682beba93ca35b9e75b4215bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.155/lotar-v0.18.0-next.155-linux-musl-arm64.tar.gz"
      sha256 "b218465e47611f51d345c632720e5b2d62918cd2c35b8ee3d0da7142166ad738"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.155/lotar-v0.18.0-next.155-linux-musl-x64.tar.gz"
      sha256 "f918470c49c1f894df80d6a1cfd90fb757465fa74fb11217f69484f662200909"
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
