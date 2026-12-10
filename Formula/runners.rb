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
      url "https://github.com/velocityzen/Runners/releases/download/0.4.0/runners-macos-arm64.tar.gz"
      sha256 "2b0277f18bf10465f6873656e10b9fdcee856da6f1c3b971169af6bc4ebda682"
    end

    depends_on arch: :arm64
    depends_on macos: :golden_gate
  end

  on_linux do
    on_intel do
      url "https://github.com/velocityzen/Runners/releases/download/0.4.0/runners-linux-x86_64.tar.gz"
      sha256 "2760e5a260112041dd33c54385d1ce0bf14f312c2e1c3d91949a062e5a2196f0"
    end
    on_arm do
      url "https://github.com/velocityzen/Runners/releases/download/0.4.0/runners-linux-aarch64.tar.gz"
      sha256 "f7962bf8ba4f918dd5beed3986e2d8e474ea423f74e9b1371cffa90368573ba2"
    end
  end

  def install
    bin.install "runners"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/runners --version").strip
  end
end
