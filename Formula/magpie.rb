class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6468/magpie-cli-darwin-arm64"
      sha256 "dc555385a287bc0599b090fe944bdce0b4444102b0bddfcf39a8eefd891be528"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6468/magpie-cli-darwin-amd64"
      sha256 "7b76db5f60e0d59b7df3204bfa5ecb1d33566bb5b9c52bb7cd5ebef4327e3696"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6468/magpie-cli-linux-arm64"
      sha256 "ffb601ae851a68146715015731e7d4d967ce4fa2706b785b0ca8b1ac873dac9d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6468/magpie-cli-linux-amd64"
      sha256 "5bce691717908f230bcead95872af023cad2cff36a590aed0c37d7715ab4ca3c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
