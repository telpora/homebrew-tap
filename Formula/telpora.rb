class Telpora < Formula
  desc "Secure localhost tunnels, request inspector, and multi-stack workbench"
  homepage "https://telpora.com"
  version "0.9.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.9.1/telpora-darwin-arm64.tar.gz"
      sha256 "e977be8c159d86f98f45b791aecd24b2f3d9579582a46fca18b273d86e84f5f2"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.9.1/telpora-darwin-amd64.tar.gz"
      sha256 "0e55f25e4bcae23411108285fe93d4ea59d45c3493a29670af592023aba0ccd8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.9.1/telpora-linux-arm64.tar.gz"
      sha256 "a14b5744f804420bc861ba93868aa25452ca2f9e749a71602c2fb0cfe940e16a"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.9.1/telpora-linux-amd64.tar.gz"
      sha256 "5863543d71e9848eb4fa111be7729aa5327e30b9178105d456cace09fc8491bd"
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
