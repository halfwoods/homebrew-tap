cask "earshot" do
  version "0.3.0"
  sha256 "13317858ce9775f81549d9620a0ef1e3032c9ad72f5a5f605768904a290b39f5"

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
