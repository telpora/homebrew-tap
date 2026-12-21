cask "telpora" do
  version "0.9.1"

  on_arm do
    sha256 "c0c0a5d0655cbeac85ee9f337d0aace1ee778b6129cfa23f07aa7a24a88599ce"
    url "https://github.com/telpora/telpora/releases/download/v0.9.1/Telpora_0.9.1_aarch64.dmg"
  end
  on_intel do
    sha256 "9dad8c7bfe41311af5ff30bb565777594b6fc7da7bbaf8619c00d3760d786a82"
    url "https://github.com/telpora/telpora/releases/download/v0.9.1/Telpora_0.9.1_x64.dmg"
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
