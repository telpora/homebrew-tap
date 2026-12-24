cask "telpora" do
  version "0.9.2"

  on_arm do
    sha256 "243e974ea0c38c93dc1d206854e4b401c566f51cc5c0ccf87b2fa4b13e30124b"
    url "https://github.com/telpora/telpora/releases/download/v0.9.2/Telpora_0.9.2_aarch64.dmg"
  end
  on_intel do
    sha256 "3ef331ca4ffb4fac0a10e6bb547908a950e0b4549fe83185c66deec030512645"
    url "https://github.com/telpora/telpora/releases/download/v0.9.2/Telpora_0.9.2_x64.dmg"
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
