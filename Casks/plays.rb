cask "plays" do
  version "0.8.0"
  sha256 "b8eb47f9fc811be136c9ce12f2d4ff952fe817f7c3970f56c370d05f80f42c54"

  url "https://github.com/velocityzen/Plays/releases/download/#{version}/Plays-#{version}-macos-aarch64.dmg"
  name "Plays"
  desc "Video and audio player"
  homepage "https://github.com/velocityzen/Plays"

  # A release for one OS alone isn't marked the latest, and a Linux one has
  # no DMG: the newest release with the DMG is the cask's.
  livecheck do
    url :url
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]
        next unless release["assets"]&.any? { |asset| asset["name"]&.end_with?("-macos-aarch64.dmg") }

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Plays.app"

  zap trash: [
    "~/Library/Application Support/plays",
    "~/Library/Caches/plays",
    "~/Library/Preferences/com.2dubs.plays.plist",
  ]
end
