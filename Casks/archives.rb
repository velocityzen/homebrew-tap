cask "archives" do
  version "0.8.0"
  sha256 "16a6fb52df9e9f56ca460f7479996d2cb3ea8268e12c29c3194a25eb193bbbe7"

  url "https://github.com/velocityzen/Archives/releases/download/#{version}/Archives.dmg"
  name "Archives"
  desc "Archive extractor"
  homepage "https://github.com/velocityzen/Archives"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :golden_gate

  app "Archives.app"

  zap trash: [
    "~/Library/Caches/com.2dubs.Archives",
    "~/Library/HTTPStorages/com.2dubs.Archives",
    "~/Library/Preferences/com.2dubs.Archives.plist",
  ]
end
