class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7504/magpie-cli-darwin-arm64"
      sha256 "dc69064ef16f16cacfa9e8b4cac692691f1dd771b160de73003ae313e8d0a581"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7504/magpie-cli-darwin-amd64"
      sha256 "19ed49eaefe30fcd87a9da8f95f81879cdf3414b48dbb68f5d00130325257bf3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7504/magpie-cli-linux-arm64"
      sha256 "bf1bf806f794a07f0f9709f390c6fd755633d85316bc32c14b9691849cb9b497"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7504/magpie-cli-linux-amd64"
      sha256 "c5d954576349bedfa63062b332a499b704db744f6647f901455390c1941ec4fc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
