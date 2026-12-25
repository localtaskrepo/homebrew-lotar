class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.22"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.22/lotar-v0.18.0-next.22-macos-arm64.tar.gz"
      sha256 "284782452acdab6ac527be107bb690f46d90c20249914183d70a0194d3b9cd40"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.22/lotar-v0.18.0-next.22-macos-x64.tar.gz"
      sha256 "ed62627f1ea9cb57a17fce0e3e0baf626770c19918a916eae199032e3a4a81c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.22/lotar-v0.18.0-next.22-linux-musl-arm64.tar.gz"
      sha256 "60cc21d6f182221931036b0f9af7665b334c623f8882ddd635a3172168c1ddd6"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.22/lotar-v0.18.0-next.22-linux-musl-x64.tar.gz"
      sha256 "82de5246879dfb9a242e56707158b41de6a5fa9074e8a948a8412d7dae2fa155"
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
