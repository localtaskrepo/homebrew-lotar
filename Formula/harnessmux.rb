class Harnessmux < Formula
  desc "Run coding-agent CLI sessions over the Agent Client Protocol"
  homepage "https://github.com/localtaskrepo/harnessmux"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/localtaskrepo/harnessmux/releases/download/v0.6.3/harnessmux-v0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "953b61ea55f7d4685449333f5c2f96f44ebb9e8b3974762a221925a094ae135b"
    end
    on_intel do
      url "https://github.com/localtaskrepo/harnessmux/releases/download/v0.6.3/harnessmux-v0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "c17922852765b59d847292d93b9e4601f73fcee813dc8534168d09c10da6126f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/localtaskrepo/harnessmux/releases/download/v0.6.3/harnessmux-v0.6.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "63aa94a2c66344f796450fbffc362bf88d3e233538c2132e1f9e7c3d4c086760"
    end
    on_intel do
      url "https://github.com/localtaskrepo/harnessmux/releases/download/v0.6.3/harnessmux-v0.6.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fe7f1bb336bbd8f63e8477a22dc3f99655f4da8ae3f4fd02013bba773bd08575"
    end
  end

  def install
    bin.install "harnessmux"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/harnessmux --version")
  end
end
