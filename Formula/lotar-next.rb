class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.38"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.38/lotar-v0.18.0-next.38-macos-arm64.tar.gz"
      sha256 "69231e56ca691ef5167230e82ef8a730e415871f6ed48102e8fd5a43da46999d"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.38/lotar-v0.18.0-next.38-macos-x64.tar.gz"
      sha256 "27cbcb4ebb0660c30ea922a5a056a7c3c523b905a424bf3c7709b17ec10d11df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.38/lotar-v0.18.0-next.38-linux-musl-arm64.tar.gz"
      sha256 "e4e99f989147701ac75cf0856fa97533956ac22f891e7486f1b7ab0a501428b5"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.38/lotar-v0.18.0-next.38-linux-musl-x64.tar.gz"
      sha256 "a64c7594f1d113a223a84303c9adbc64f9ebade4a6136db93e018f91a730fd3a"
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
