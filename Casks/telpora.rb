cask "telpora" do
  version "0.0.1"

  on_arm do
    sha256 "418457c97050a87c88faeb71ac35e418f600a2488ae4465086eacdbe33e7f04f"
    url "https://github.com/telpora/telpora/releases/download/v0.0.1/Telpora_0.0.1_aarch64.dmg"
  end
  on_intel do
    sha256 "e4ee355df91b4411e59341cb3539a70d75a6f91ba2ed678d69c611403460e612"
    url "https://github.com/telpora/telpora/releases/download/v0.0.1/Telpora_0.0.1_x64.dmg"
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
