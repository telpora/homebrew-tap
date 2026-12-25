class Telpora < Formula
  desc "Secure localhost tunnels, request inspector, and multi-stack workbench"
  homepage "https://telpora.com"
  version "0.9.3"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.9.3/telpora-darwin-arm64.tar.gz"
      sha256 "fe3a216060448a17a231e07747dc140c2f3c3c2e5814823b1f591a6a6f034f3a"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.9.3/telpora-darwin-amd64.tar.gz"
      sha256 "2ac8fbc1b23acea45fbcf0d4036f638b4f20235e260fa403d2ad8346d0a406ce"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.9.3/telpora-linux-arm64.tar.gz"
      sha256 "5a0304b9f23eda0cd8648c01c8ab9d919a1c3f2daa720a028d9ecb56b4d37bb1"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.9.3/telpora-linux-amd64.tar.gz"
      sha256 "fb8e59f6c980cd3cab1901f4258c0df23e803a764b558dcf5197f74f437d1810"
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
