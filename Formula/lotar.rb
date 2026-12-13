class Lotar < Formula
  desc "Local-first task and project management CLI"
  homepage "https://github.com/localtaskrepo/lotar"
  version "0.16.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.17/lotar-v0.16.17-macos-arm64.tar.gz"
      sha256 "c67f97344bcbc6fd4123ca507e412941c68c04a2b7407bb930ae60cd70a52d4a"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.17/lotar-v0.16.17-macos-x64.tar.gz"
      sha256 "08e165f90bb714301ff11f8a8a6dd781aa78fd8eeb42342e1fa6ba727e27d29d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.17/lotar-v0.16.17-linux-musl-arm64.tar.gz"
      sha256 "f47c6ae93e9b3da8ccb21833c1ac040da2edec74e20bd0cad7a7bf6606838ebf"
    else
      url "https://github.com/localtaskrepo/lotar/releases/download/v0.16.17/lotar-v0.16.17-linux-musl-x64.tar.gz"
      sha256 "07ec3da9f98060de0c967aad4c31eb40ebb340763167164621e5664d7b51a7da"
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
