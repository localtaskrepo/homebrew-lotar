class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.30"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.30/lotar-v0.18.0-next.30-macos-arm64.tar.gz"
      sha256 "3533672e6f00449c764eeaa87fd2407def874ab8adefbb93e9890bce50640be6"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.30/lotar-v0.18.0-next.30-macos-x64.tar.gz"
      sha256 "a754bfcccad02244f1e3bf3214a512a378da3934660d7694eb6441296ea045f5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.30/lotar-v0.18.0-next.30-linux-musl-arm64.tar.gz"
      sha256 "5db050ca5dcefd234104facfebcb8af17194afdd6aa2043b893e9d03d660a953"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.30/lotar-v0.18.0-next.30-linux-musl-x64.tar.gz"
      sha256 "77864fa8d115f59afa746bbefa1c0151b7a1b1649bb83ca522b8992f3d7b8416"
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
