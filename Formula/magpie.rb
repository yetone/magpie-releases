class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8053/magpie-cli-darwin-arm64"
      sha256 "6e4d66d5872b948cd2cdf45eecc38370067aaa98b03a4b919884c19e615fa72d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8053/magpie-cli-darwin-amd64"
      sha256 "7a9b9e371ef50c0f3c08ec227e36fec884fd0e59cc50ac7a52f88fdae67d1f5e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8053/magpie-cli-linux-arm64"
      sha256 "b4c49d4a96d2502ca5f916e030a1eefaaed0cdced0e40a539c41ba423701fab8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8053/magpie-cli-linux-amd64"
      sha256 "e3b2c4d73118327803dc9c054cc709e200d9a7bc93793301354435905d372a31"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
