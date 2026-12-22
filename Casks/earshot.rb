cask "earshot" do
  version "0.2.8"
  sha256 "3db8f37ed70f6e70bd8e109ee3119eccfc9b91fe5b0e58cfaa0910f0f5eaa029"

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
