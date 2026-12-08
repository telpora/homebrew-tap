class Telpora < Formula
  desc "Secure localhost tunnels, request inspector, and multi-stack workbench"
  homepage "https://telpora.com"
  version "0.0.3"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.0.3/telpora-darwin-arm64.tar.gz"
      sha256 "f5f69e159e055d529b30e04becb4ae16e66c63f663aed87b918d18d78ffc30a8"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.0.3/telpora-darwin-amd64.tar.gz"
      sha256 "f134f84a9e718da216003ff854ab19d50fd91cd770d76e14b66252d038da7fe0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/telpora/telpora/releases/download/v0.0.3/telpora-linux-arm64.tar.gz"
      sha256 "b34a3f9882b9c25f3a05786e7fd0b07cf56d0da17ccfa2c2596c95dc395c1d73"
    else
      url "https://github.com/telpora/telpora/releases/download/v0.0.3/telpora-linux-amd64.tar.gz"
      sha256 "268dd34d94b8f312a4e89be86510bd2b9c84b993a7e05dd2c5eff1ac3b8575bd"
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
