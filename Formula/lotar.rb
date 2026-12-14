class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.18/lotar-v0.16.18-macos-arm64.tar.gz"
      sha256 "95beefac6c148f2db8687c9d057bf6a72910b9b0b766759bc0c4c113d2619cc8"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.18/lotar-v0.16.18-macos-x64.tar.gz"
      sha256 "e7662253453057cd11f681053352ca9537aab5815e995b564614a78d48849ba9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.18/lotar-v0.16.18-linux-musl-arm64.tar.gz"
      sha256 "bcfaefb1cbdd5ab5a44d4d6685d1560bf996e9411f64ebb39c0daa5d60788d52"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.18/lotar-v0.16.18-linux-musl-x64.tar.gz"
      sha256 "a9348f867b5427dd3825d2b04dccb241c142ed6b54bfd7140d9cb626839bf644"
    end
  end

  def install
    # lotar looks for lotar-agent-wrapper in its own folder (DEV-1276).
    bin.install "lotar", "lotar-agent-wrapper"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
    assert_predicate bin/"lotar-agent-wrapper", :executable?
  end
end
