class Telpora < Formula
  desc "Secure localhost tunnels, request inspector, and multi-stack workbench"
  homepage "https://telpora.com"
  version "0.0.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.0.2/telpora-darwin-arm64.tar.gz"
      sha256 "5a809b5a3564b2fd6ad65a71b96d25688c57d6a1e081e80a1f1ab8df7d4cde22"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.0.2/telpora-darwin-amd64.tar.gz"
      sha256 "28988e1c62f7918b11965311aa0221783099d66d03630a7f4ef7e3de52079e37"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.0.2/telpora-linux-arm64.tar.gz"
      sha256 "2b36d73c589db58906f3e45f4ee0e1788e4a4b4a24838a30873af2d7db33867b"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.0.2/telpora-linux-amd64.tar.gz"
      sha256 "9f4961c7aadf56c9236de5d9ac35c31df9416832db11b6246c0541d29aaf9a0b"
    end
  end

  def install
    bin.install "telpora"
    generate_completions_from_executable(bin/"telpora", "completion")
  end

  test do
    system "#{bin}/telpora", "--version"
  end
end
