class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.16/lotar-v0.18.0-next.16-macos-arm64.tar.gz"
      sha256 "f588c31e972ba44aa44bdafd9538c646982fea6b6463c29855d6a80dabecc018"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.16/lotar-v0.18.0-next.16-macos-x64.tar.gz"
      sha256 "67cdd0db9130bc0653476bb4b99b01a5e3d81aae4b132c0f683f727ea47e4f56"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.16/lotar-v0.18.0-next.16-linux-musl-arm64.tar.gz"
      sha256 "ce85bbaf037f5c59729ef015247f1c4878e48ae859fbe07aea3a7a891f505e26"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.16/lotar-v0.18.0-next.16-linux-musl-x64.tar.gz"
      sha256 "c8b47944241f4861f34e883b89124dbc992fe3aeb6e80f4d8e63137ff38fafa3"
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
