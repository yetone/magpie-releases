class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7033/magpie-cli-darwin-arm64"
      sha256 "650e88c4a60d51f85157f1f38ba4a3b0a38a5414cf962b2f05b283b9684aea3e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7033/magpie-cli-darwin-amd64"
      sha256 "b8750d9033d07a5a40442692fd0c130b966464b79c21e9dbfdab16775e79d460"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7033/magpie-cli-linux-arm64"
      sha256 "1d25664dc7bfc634deb87ca71ca077173010992f94a2dce1bd9e8f9b05c5caba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7033/magpie-cli-linux-amd64"
      sha256 "f82dd5861572b27851a80643ab3f52730fcaeaed9942f1968fc3ee1a22e6dc52"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
