cask "telpora" do
  version "0.0.2"

  on_arm do
    sha256 "5e46357baf1a0b4aad1e6e187c91e1eeb7aabc821c7fe4851bfde03ef0a96e6c"
    url "https://github.com/telpora/telpora/releases/download/v0.0.2/Telpora_0.0.2_aarch64.dmg"
  end
  on_intel do
    sha256 "2938c86d14e8f5dbb2216ccf4206c5511b4aea6e1d99090d9d2b1eae0a469e4c"
    url "https://github.com/telpora/telpora/releases/download/v0.0.2/Telpora_0.0.2_x64.dmg"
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
