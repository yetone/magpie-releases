class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5055/magpie-cli-darwin-arm64"
      sha256 "8cfa0f02e6a25ccf7090ccd198352d6525bbb6ee24d7ca24f7958186d2d770a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5055/magpie-cli-darwin-amd64"
      sha256 "0e53eba34f523660240135a53b46b38f79b80882c9c197439b2e2d8bac50f00b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5055/magpie-cli-linux-arm64"
      sha256 "5e0197be5c45c81f1ea8c61d662d1b43cbfdae01498824d8d570a8ebe95e49c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5055/magpie-cli-linux-amd64"
      sha256 "a7ae66cfab18f79f3335ea7ec2e8b5ce5bc32b4b7aa03bc1e497c6a9c712a9c6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
