class Telpora < Formula
  desc "Secure localhost tunnels, request inspector, and multi-stack workbench"
  homepage "https://telpora.com"
  version "0.0.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.0.1/telpora-darwin-arm64.tar.gz"
      sha256 "74f59809888c20975e16154efc8be400eae44c6189ee8d290247af18856ab1f6"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.0.1/telpora-darwin-amd64.tar.gz"
      sha256 "3de2bf608941533d53de0ed2549c0c13c08a83642bbf8e61fc65c2dcab308638"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.0.1/telpora-linux-arm64.tar.gz"
      sha256 "18f1ae7be400481376684899833dbbe6bdeb6bc44dd9467dc45024a231cc6d8f"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.0.1/telpora-linux-amd64.tar.gz"
      sha256 "43851e8535464d53b11b0a0e72593b26eb6d3e0d22e390bf079f1a4f74b29f39"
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
