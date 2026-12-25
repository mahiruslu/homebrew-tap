cask "speakeasy" do
  version "0.3.0"
  sha256 "b670b7b5ea6e42e2d750d9699ef1bce0266ac00d8190ab911f6d9fe4e006e0dd"

  url "https://github.com/mahiruslu/speakeasy/releases/download/v#{version}/Speakeasy.zip"
  name "Speakeasy"
  desc "Menu-bar dictation that runs entirely on your Mac"
  homepage "https://github.com/mahiruslu/speakeasy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Speakeasy.app"

  uninstall quit: "io.github.mahiruslu.speakeasy"

  zap trash: [
    "~/Library/Application Support/Dictation",
    "~/Library/Caches/io.github.mahiruslu.speakeasy",
    "~/Library/Preferences/io.github.mahiruslu.speakeasy.plist",
  ]
end
