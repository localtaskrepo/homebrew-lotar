class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.19"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.19/lotar-v0.16.19-macos-arm64.tar.gz"
      sha256 "f3aaddc067f81bfda891347497c705c27ed3b8098eb28b17c56aacbad8e0db51"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.19/lotar-v0.16.19-macos-x64.tar.gz"
      sha256 "f61c9ebfce0ef4c6b1d11fa9a710ad7e7926f4aca776642fb74cb12635dcdcb1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.19/lotar-v0.16.19-linux-musl-arm64.tar.gz"
      sha256 "b839ffe9ff4e8cbffbb98f3308a8a5ff3970f9e3b957007a3e6a132ff73fc8d3"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.19/lotar-v0.16.19-linux-musl-x64.tar.gz"
      sha256 "dadae5b9f5e474f485f63adbd4f9d3c379c3265707691d79452c02b966fb2504"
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
