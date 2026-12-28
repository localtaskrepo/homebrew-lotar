class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.73"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.73/lotar-v0.18.0-next.73-macos-arm64.tar.gz"
      sha256 "09f89aa3327631fb43b4693185aa88d5773ceba3f11a1a00d807feb902203149"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.73/lotar-v0.18.0-next.73-macos-x64.tar.gz"
      sha256 "9896d8343a5305ab80719ffe4682666d811896badfc380bad17ff0d397b335fc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.73/lotar-v0.18.0-next.73-linux-musl-arm64.tar.gz"
      sha256 "3e07524fc5a98aaaee0282ae3d9bf6a3e9658d714c2ec87fbb7dacab00fd3791"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.73/lotar-v0.18.0-next.73-linux-musl-x64.tar.gz"
      sha256 "7465e7628da6cffd8c6b0b46b927f4003413c5618c7fb8695cb16bec43cb308a"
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
