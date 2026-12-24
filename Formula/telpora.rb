class Telpora < Formula
  desc "Secure localhost tunnels, request inspector, and multi-stack workbench"
  homepage "https://telpora.com"
  version "0.9.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.9.2/telpora-darwin-arm64.tar.gz"
      sha256 "336162e8a2b310354d16a9eedd98e2777aa6b80bfafb855daed072144d352ffc"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.9.2/telpora-darwin-amd64.tar.gz"
      sha256 "36fa9a1023236ee1da626cb5e32293f8c0d715843d31e990db1320c307ca5734"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.9.2/telpora-linux-arm64.tar.gz"
      sha256 "0ffe49f6b8e33f7e1680b1b2c34874ce8438ad4b16d029bfc6bac399999f0793"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.9.2/telpora-linux-amd64.tar.gz"
      sha256 "6d9c750ef45285937e356bf657d59ad7c1ab43404312829fdde5340b6ec72565"
    end
  end

  def install
    bin.install "telpora"
    bin.install_symlink "telpora" => "tp" unless (bin/"tp").exist?
    generate_completions_from_executable(bin/"telpora", "completion")
  end

  test do
    system "#{bin}/telpora", "--version"
    system "#{bin}/tp", "--version" if (bin/"tp").exist?
  end
end
