class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.15.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.15.7/lotar-v0.15.7-macos-arm64.tar.gz"
      sha256 "21dccb26f2718b5abb5fb6d70669878d17e317de788ffbf6847ab5342c602afe"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.15.7/lotar-v0.15.7-macos-x64.tar.gz"
      sha256 "27b469284e127aa5791357dd237d6cf85d7a2d94a984d9f80774ccedec3b6333"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.15.7/lotar-v0.15.7-linux-musl-arm64.tar.gz"
      sha256 "01b7802485e3f4dcfd02fe3316b2fe92bd568c0d002b01a928ddc678cc5b6d1f"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.15.7/lotar-v0.15.7-linux-musl-x64.tar.gz"
      sha256 "116b284c89c84cd6679520bd5cfad4d1833bd877ffcda6ada3f6bb47f8c4f7a7"
    end
  end

  def install
    bin.install "lotar"
  end

  test do
    assert_match "lotar", shell_output("#{bin}/lotar --version")
  end
end
