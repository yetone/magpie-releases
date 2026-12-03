class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5510/magpie-cli-darwin-arm64"
      sha256 "5d64697d55a6c4b99ea5aaa89cc3772232e22316086eaa8faa2724d743f20595"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5510/magpie-cli-darwin-amd64"
      sha256 "04fc43c9c72705978d7448b46b7369db56db3da6bf3eccd0dd532b4340641afe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5510/magpie-cli-linux-arm64"
      sha256 "666c787349b85ebe97670a19d7a100fb7e56c8677600ad8db3ac906de572e6da"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5510/magpie-cli-linux-amd64"
      sha256 "7a6e9d838302a5e3a11a50f0bae566badb91f185f79340fc5f2916387caf2cc0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
