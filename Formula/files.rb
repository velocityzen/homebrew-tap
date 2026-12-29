class Files < Formula
  desc "Compare, copy and sync folders, and sort photos, music and videos by tags"
  homepage "https://github.com/velocityzen/files"

  # A release with no builds, as one tagged without notes, isn't the
  # formula's.
  livecheck do
    url :stable
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]
        next unless release["assets"]&.any? { |asset| asset["name"] == "files-macos-arm64.tar.gz" }

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/velocityzen/files/releases/download/2.0.0/files-macos-arm64.tar.gz"
      sha256 "d73c4f3626946c41aed5e749f6329bb1ef13c7004ca0a3d4c1b0cca8eb54bc26"
    end

    depends_on arch: :arm64
    depends_on macos: :golden_gate
  end

  on_linux do
    on_intel do
      url "https://github.com/velocityzen/files/releases/download/2.0.0/files-linux-x86_64.tar.gz"
      sha256 "27ae0d73e7999a3997e2b4075c64a058e83b7f889f7a58432423bd6bec9ebb08"
    end
    on_arm do
      url "https://github.com/velocityzen/files/releases/download/2.0.0/files-linux-aarch64.tar.gz"
      sha256 "f4b0b8639decbf0f6dfab7426c18acd31a022b45f17b89e0b41414f3651816ce"
    end
  end

  def install
    bin.install "files"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/files --version").strip
  end
end
