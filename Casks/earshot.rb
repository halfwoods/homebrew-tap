cask "earshot" do
  version "0.2.5"
  sha256 "d655a0ac2864305917c494d9e56fd467a83758f155032dfc9ef1975837d0bce0"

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
