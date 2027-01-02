cask "plays" do
  version "0.15.0"
  sha256 "043078b9c910fbe2f5e2cf7cc954acbfa9d2f92d099d86385482601b39f73981"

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
