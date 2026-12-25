class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.25"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.25/lotar-v0.18.0-next.25-macos-arm64.tar.gz"
      sha256 "5e00b68627b76390f3d3095adb313bccc34936fce7280482bde9858a7e4b6c4e"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.25/lotar-v0.18.0-next.25-macos-x64.tar.gz"
      sha256 "90807cf364ccb4afc8766afb5e4d93103bd2977fe7d71528904fa5ec4c9b5b35"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.25/lotar-v0.18.0-next.25-linux-musl-arm64.tar.gz"
      sha256 "09625ca838748cc439c6f9a1dab2ed3b273ad97be0e3be0aa937e9f435b8d2b0"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.25/lotar-v0.18.0-next.25-linux-musl-x64.tar.gz"
      sha256 "15905445d9af3dac37ace38aae73015e4b0da06049301d3dd4c5a1cf1da51ed2"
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
