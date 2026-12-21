cask "earshot" do
  version "0.2.0"
  sha256 "b20f0605399df5b86ea82b841d3f498de8aaa9d351e58d88dc1bee9e797dd7a2"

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
