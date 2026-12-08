cask "telpora" do
  version "0.0.3"

  on_arm do
    sha256 "5b1a13fdceefa7c03592c045ed7676ecdc33ae4e8fe5ea0c69e640d7d6807660"
    url "https://github.com/telpora/telpora/releases/download/v0.0.3/Telpora_0.0.3_aarch64.dmg"
  end
  on_intel do
    sha256 "d9c591f5d05133c0768695b3b0f797f8c3be27e8ec2b1fa2bc8d214d236621c3"
    url "https://github.com/telpora/telpora/releases/download/v0.0.3/Telpora_0.0.3_x64.dmg"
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
