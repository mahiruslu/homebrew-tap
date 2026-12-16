cask "kadraj" do
  version "1.0.1"
  sha256 "7bba370f15809bac76a5b2a9067e6b409ca377151d827f58bc37f7da3c554511"

  url "https://github.com/mahiruslu/kadraj/releases/download/v#{version}/Kadraj.zip"
  name "Kadraj"
  desc "Screenshot tool with annotation, OCR, scrolling capture and recording"
  homepage "https://github.com/mahiruslu/kadraj"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Kadraj updates itself from the menu (and checks daily), so brew leaves upgrades to it.
  auto_updates true
  depends_on macos: :sonoma

  app "Kadraj.app"

  uninstall quit: "com.mahiruslu.kadraj"

  zap trash: [
    "~/Library/Application Support/Kadraj",
    "~/Library/Caches/com.mahiruslu.kadraj",
    "~/Library/Preferences/com.mahiruslu.kadraj.plist",
  ]
end
