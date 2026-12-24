class Appstores < Formula
  desc "Releases, downloads, crashes and reviews of all your App Store apps"
  homepage "https://github.com/velocityzen/appstores"

  # A release with no builds, as one tagged without notes, isn't the
  # formula's.
  livecheck do
    url :stable
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]
        next unless release["assets"]&.any? { |asset| asset["name"] == "appstores-macos-arm64.tar.gz" }

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/velocityzen/appstores/releases/download/0.1.0/appstores-macos-arm64.tar.gz"
      sha256 "0400aed825514992319207ec3ab8f7afffd7e46ba2f54fdc2e77bd0f32a2710a"
    end

    depends_on arch: :arm64
    depends_on macos: :golden_gate
  end

  on_linux do
    on_intel do
      url "https://github.com/velocityzen/appstores/releases/download/0.1.0/appstores-linux-x86_64.tar.gz"
      sha256 "9da40727ce6678d26619fdb5df6dc17dceca8336ffa61490200e1af382bc3eab"
    end
    on_arm do
      url "https://github.com/velocityzen/appstores/releases/download/0.1.0/appstores-linux-aarch64.tar.gz"
      sha256 "89d33113e540f5c6556d58fa16873501140610fdad12bcb66761a7daef3a40ce"
    end
  end

  def install
    bin.install "appstores"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/appstores --version").strip
  end
end
