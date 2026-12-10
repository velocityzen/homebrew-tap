class Runners < Formula
  desc "See every CI run that is still going, down to the job and its runner"
  homepage "https://github.com/velocityzen/Runners"

  # A release with no builds, as one tagged without notes, isn't the
  # formula's.
  livecheck do
    url :stable
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]
        next unless release["assets"]&.any? { |asset| asset["name"] == "runners-macos-arm64.tar.gz" }

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/velocityzen/Runners/releases/download/0.3.3/runners-macos-arm64.tar.gz"
      sha256 "a28bec0d743e862bbf581bfd200cb3322dbd7ba7f8bbbe8a5ad3bd80d784aebb"
    end

    depends_on arch: :arm64
    depends_on macos: :golden_gate
  end

  on_linux do
    on_intel do
      url "https://github.com/velocityzen/Runners/releases/download/0.3.3/runners-linux-x86_64.tar.gz"
      sha256 "636f461c4841e5c8ae387d3294f7d931810b350468d4c3e830aa95f39f36c044"
    end
    on_arm do
      url "https://github.com/velocityzen/Runners/releases/download/0.3.3/runners-linux-aarch64.tar.gz"
      sha256 "becc0f06337c5654aaf433c9b0dc52e9124ff7149b44bf7896f92fbe4e52fb8c"
    end
  end

  def install
    bin.install "runners"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/runners --version").strip
  end
end
