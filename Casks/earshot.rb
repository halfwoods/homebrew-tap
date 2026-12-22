cask "earshot" do
  version "0.3.1"
  sha256 "459a04cc0364565730a0bae78d4ea43503dac669d0ab80946b825a5a942be600"

  url "https://github.com/halfwoods/earshot/releases/download/v#{version}/Earshot-#{version}.dmg"
  name "Earshot"
  desc "Transcribes calls on-device and saves them as Markdown notes"
  homepage "https://github.com/halfwoods/earshot"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Earshot.app"

  uninstall quit: "com.halfwoods.earshot"

  # Call notes and any unfinished call are left alone.
  zap trash: "~/Library/Preferences/com.halfwoods.earshot.plist"
end
