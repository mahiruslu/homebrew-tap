cask "speakeasy" do
  version "0.2.0"
  sha256 "4e74554c3340acbbbb4acdfc296d749ee923fda88ea3ba75fcd6526bc1ad60ac"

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
