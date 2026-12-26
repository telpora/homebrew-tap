cask "telpora" do
  version "0.9.4"

  on_arm do
    sha256 "ee01dce3fb31b6bb27dea4608fc587c56b0db1fc20df126ac6738ddea591d547"
    url "https://github.com/telpora/telpora/releases/download/v0.9.4/Telpora_0.9.4_aarch64.dmg"
  end
  on_intel do
    sha256 "3acee5243a36f18b6d13fbd17f329da7ed7e3113be92b17f430619597b91f658"
    url "https://github.com/telpora/telpora/releases/download/v0.9.4/Telpora_0.9.4_x64.dmg"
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
