class LotarNext < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.18.0-next.140"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.140/lotar-v0.18.0-next.140-macos-arm64.tar.gz"
      sha256 "1dc0d3d40a102c23e096e631fc9687a6da5b249464c1dab9bfe76f203e23075e"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.140/lotar-v0.18.0-next.140-macos-x64.tar.gz"
      sha256 "59939f3e82805cc01f7408a7f193426ac393499fb40c49648188702825dc076f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.140/lotar-v0.18.0-next.140-linux-musl-arm64.tar.gz"
      sha256 "308431cb2297b4c673428c686054965080a2758b203b41df99e9cfdc201b3539"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.18.0-next.140/lotar-v0.18.0-next.140-linux-musl-x64.tar.gz"
      sha256 "f94118df47ec995e7d2d3ad098d16512b5b2c19a680defdc5fd7ff3006530071"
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
