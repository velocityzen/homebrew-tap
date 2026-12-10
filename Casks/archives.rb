cask "archives" do
  version "0.1.0"
  sha256 "983cf33737771edab3b338aa08c0bd635cfd91d035dd429a93def26499a09729"

  url "https://github.com/velocityzen/Archives/releases/download/#{version}/Archives.dmg"
  name "Archives"
  desc "Archive extractor"
  homepage "https://github.com/velocityzen/Archives"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Archives.app"

  zap trash: [
    "~/Library/Caches/com.2dubs.Archives",
    "~/Library/HTTPStorages/com.2dubs.Archives",
    "~/Library/Preferences/com.2dubs.Archives.plist",
  ]
end
