cask "wool" do
  version "1.1.0"
  sha256 "a643f6ebea23a8b8245ab61d35bf51b221da0f938561e43b5fd797d2b387c5db"

  url "https://github.com/velocityzen/Wool/releases/download/#{version}/Wool.dmg"
  name "Wool"
  desc "Locks the screen and keyboard while you clean them"
  homepage "https://github.com/velocityzen/Wool"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Wool.app"

  # No zap: Wool keeps no settings or files of its own.
end
