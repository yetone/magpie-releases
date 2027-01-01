class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8191/magpie-cli-darwin-arm64"
      sha256 "feb29ae641edcafc71e245288513061da01039ba3636a56205467dee75701934"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8191/magpie-cli-darwin-amd64"
      sha256 "ad371f8f57a4d8927ba45d07bb3684738997769b73448c64006e282507b676c7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8191/magpie-cli-linux-arm64"
      sha256 "3e419e6058951f8fc6008ee73aea3a266268e9b3584dea130c14272e6cf4ea15"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8191/magpie-cli-linux-amd64"
      sha256 "6da150b48f774cd816cf18daed6af7d0e3ab8f6fed47c77b718f8c86365b768c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
