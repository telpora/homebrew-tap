cask "telpora" do
  version "0.9.3"

  on_arm do
    sha256 "f60066af82d9d7dbc368fe08ea44efd39eb712e729ae3fadb5e9d6600dc80379"
    url "https://github.com/telpora/telpora/releases/download/v0.9.3/Telpora_0.9.3_aarch64.dmg"
  end
  on_intel do
    sha256 "99ae1f0d261f3a8395961f1c6e702de689a54ab05adad2232852daa269d5fe60"
    url "https://github.com/telpora/telpora/releases/download/v0.9.3/Telpora_0.9.3_x64.dmg"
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
