class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.15/lotar-v0.16.15-macos-arm64.tar.gz"
      sha256 "e3a6ff094a48d3cc1c7f37cc958a90a890099f933a30399c8077111f169866e4"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.15/lotar-v0.16.15-macos-x64.tar.gz"
      sha256 "e20a576340a6c7068e56dc21c707e3f6fdb8da88e1826517d372935a7b39ea14"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.15/lotar-v0.16.15-linux-musl-arm64.tar.gz"
      sha256 "1be83de2f83a11c7c541a9d94db9e641136e7acd7456afa819f635c88578310b"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.15/lotar-v0.16.15-linux-musl-x64.tar.gz"
      sha256 "4b17308eeb02c5a255a252a83670109cf458e22c41f6baa4ad25bce6c68931fe"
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
