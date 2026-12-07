cask "telpora" do
  version "0.1.0-alpha.1"

  on_arm do
    sha256 "21e5f5ad69e761453701ac9a886ed124a49696b27c6739975c789dff8a3e8fb6"
    url "https://github.com/telpora/telpora/releases/download/v0.1.0-alpha.1/Telpora_0.1.0-alpha.1_aarch64.dmg"
  end
  on_intel do
    sha256 "ac4203f1aa39738057aa05425faea4ee438d95ff2bc2ce77a1eccf3d6cce0446"
    url "https://github.com/telpora/telpora/releases/download/v0.1.0-alpha.1/Telpora_0.1.0-alpha.1_x64.dmg"
  end

  name "Telpora"
  desc "Native desktop workbench for localhost tunnels, request inspection, and stacks"
  homepage "https://telpora.com"

  app "Telpora.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Telpora.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.telpora.desktop",
    "~/Library/Caches/com.telpora.desktop",
    "~/Library/Preferences/com.telpora.desktop.plist",
  ]
end
