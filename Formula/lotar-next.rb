class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.128"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.128/lotar-v0.18.0-next.128-macos-arm64.tar.gz"
      sha256 "3fae7c69f05975826c277dea8824a31ebca802aec932ccd47455f366b0e010b8"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.128/lotar-v0.18.0-next.128-macos-x64.tar.gz"
      sha256 "8890805d6d2fd67a27ae33f9e0d95158980375eae4263a8974634f48aa95d271"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.128/lotar-v0.18.0-next.128-linux-musl-arm64.tar.gz"
      sha256 "a7eae87affd778e7c109eb517a30d6565e4140f6a5a2b74c8e767657ceecd675"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.128/lotar-v0.18.0-next.128-linux-musl-x64.tar.gz"
      sha256 "6209d9cd462ac5366d338f80092ac891eafd6329fe4bcbce5b77cc61fff009ba"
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
