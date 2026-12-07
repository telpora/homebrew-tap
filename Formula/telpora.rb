class Telpora < Formula
  desc "Secure localhost tunnels, request inspector, and multi-stack workbench"
  homepage "https://telpora.com"
  version "0.1.0-alpha.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.1.0-alpha.1/telpora-darwin-arm64.tar.gz"
      sha256 "67de03ffbd3b06c0b066d25a093909d3293e28519a7c29458fd3fa55029a95a5"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.1.0-alpha.1/telpora-darwin-amd64.tar.gz"
      sha256 "33f1f851bab9bb2a8816452748579cc88738603208efc21eac00aea0e22fc567"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.1.0-alpha.1/telpora-linux-arm64.tar.gz"
      sha256 "6ea0e88d8e0762d5c8c3dc35862329f967eaba4754ba1de4abfbd83b7d805368"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.1.0-alpha.1/telpora-linux-amd64.tar.gz"
      sha256 "6a69edb539d923a42ccc81dda85db6e13a14a690e003bd382c8f3bc6f998079a"
    end
  end

  def install
    bin.install "telpora"
  end

  test do
    system "#{bin}/telpora", "--version"
  end
end
