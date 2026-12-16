cask "speakeasy" do
  version "0.1.1"
  sha256 "eb028f6f7bce147f3cd7e60e5e6371d75e7b4c5b9c1dfec34a45ba42db959bc2"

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
