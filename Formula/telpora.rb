class Telpora < Formula
  desc "Secure localhost tunnels, request inspector, and multi-stack workbench"
  homepage "https://telpora.com"
  version "0.9.4"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.9.4/telpora-darwin-arm64.tar.gz"
      sha256 "2286211aa8a574335d475e9e5723e10a0b404fb5138bb5c7c150109746c63b4e"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.9.4/telpora-darwin-amd64.tar.gz"
      sha256 "b74430881f9048813fbb8bf12b7154e96b766139dc9c7c2f49f8ffb6653ac41e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.9.4/telpora-linux-arm64.tar.gz"
      sha256 "34676093d9b33847f06de66fdac0d009492d544a672d80de013295a1eda8cb90"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.9.4/telpora-linux-amd64.tar.gz"
      sha256 "42a61588ab281e69114cb4a9335b6389dfc35fe54ead1c6f6763c2363f764868"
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
