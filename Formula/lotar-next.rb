class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.77"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.77/lotar-v0.18.0-next.77-macos-arm64.tar.gz"
      sha256 "8e51ae6f9ee93a659583e88af6e9543e893e8915a794470a17ec26765b8a53da"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.77/lotar-v0.18.0-next.77-macos-x64.tar.gz"
      sha256 "f8b8cefe527cc5a71e4dbba910d4c9b29d4e9030878a639c00929a69e952095c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.77/lotar-v0.18.0-next.77-linux-musl-arm64.tar.gz"
      sha256 "f83657ef1adf9c3de9217b4467c8e7e85f0ebe6c9d9b6a85d93d72d59157dcca"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.77/lotar-v0.18.0-next.77-linux-musl-x64.tar.gz"
      sha256 "673a17e6eb1348b51f554d3000d762224749b5601d14bcf8528f65158a5fa93a"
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
