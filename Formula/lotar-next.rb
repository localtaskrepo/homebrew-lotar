class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.117"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.117/lotar-v0.18.0-next.117-macos-arm64.tar.gz"
      sha256 "d92ca269dc6da60c1195304acc5541194e633b65596132ffb601efe1fd24deda"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.117/lotar-v0.18.0-next.117-macos-x64.tar.gz"
      sha256 "5688be562bb6c028dde2fe0cb28c202ae0e6865435f014c915dd534af9a1bb25"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.117/lotar-v0.18.0-next.117-linux-musl-arm64.tar.gz"
      sha256 "36ec329ad1c07bbde17ae72b2be03abac2aca3445cba8aadaba97c5e104d1abc"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.117/lotar-v0.18.0-next.117-linux-musl-x64.tar.gz"
      sha256 "db67e71adc97098228b2d0418fc6745827d58c9c6f3acb09d0ffc927536ae40b"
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
