class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5325/magpie-cli-darwin-arm64"
      sha256 "32d79aaa4e76eb68653dce20d6f04bfb90164fe1009c9a6540adc7a1a6cdefa9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5325/magpie-cli-darwin-amd64"
      sha256 "d8530880e82a70c270853389e78893d018b7f2c7176b6e9da70bae068185938d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5325/magpie-cli-linux-arm64"
      sha256 "d404c974efe3261843cc9abb6477afcf4534363ad4cbd57ead545153bbf9fa97"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5325/magpie-cli-linux-amd64"
      sha256 "75b996ec9d048850a132d6f0681ed6b67752e9316c5818dee915f75406351c52"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
