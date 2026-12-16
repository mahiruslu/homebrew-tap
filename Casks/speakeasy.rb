cask "speakeasy" do
  version "0.1.0"
  sha256 "daa93e3b9e210ae8449e43101fa93c37f3361af33d3d21ba6b4b51d30e7a51a8"

  url "https://github.com/mahiruslu/speakeasy/releases/download/v#{version}/Speakeasy.zip"
  name "Speakeasy"
  desc "Menu-bar dictation that runs entirely on your Mac"
  homepage "https://github.com/mahiruslu/speakeasy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Speakeasy.app"

  uninstall quit: "io.github.mahiruslu.speakeasy"

  zap trash: [
    "~/Library/Application Support/Speakeasy",
    "~/Library/Caches/io.github.mahiruslu.speakeasy",
    "~/Library/Preferences/io.github.mahiruslu.speakeasy.plist",
  ]
end
