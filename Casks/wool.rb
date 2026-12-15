cask "wool" do
  version "1.4.0"
  sha256 "205c0fcbd4027d1d71e72efb5e5e7d028546f58f05ada6650477fd2a458ccfab"

  url "https://github.com/velocityzen/Wool/releases/download/#{version}/Wool.dmg"
  name "Wool"
  desc "Locks the screen and keyboard while you clean them"
  homepage "https://github.com/velocityzen/Wool"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Wool.app"

  zap trash: [
    "~/Library/Caches/com.2dubs.wool",
    "~/Library/HTTPStorages/com.2dubs.wool",
    "~/Library/Preferences/com.2dubs.wool.plist",
  ]
end
