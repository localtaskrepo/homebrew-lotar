class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.14/lotar-v0.16.14-macos-arm64.tar.gz"
      sha256 "33f29deb760e5e97f33455d71e3c18765691cfba9deb59cc0896b711ad5f3d5d"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.14/lotar-v0.16.14-macos-x64.tar.gz"
      sha256 "9336da64a44ec8ee1909aaf2f99cb7601f078799de12c835b51a00fe264f773e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.14/lotar-v0.16.14-linux-musl-arm64.tar.gz"
      sha256 "0373b6aca99086fb3abd7d93fab91c4563cd91133ad209548cd56b6c1eab68a3"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.14/lotar-v0.16.14-linux-musl-x64.tar.gz"
      sha256 "d29ae578f0d9e7c0bc0eed6a0579ecd2382ff01c6434bc32a6a5f33b9b0a1de8"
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
