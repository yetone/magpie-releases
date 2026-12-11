class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6264/magpie-cli-darwin-arm64"
      sha256 "98bdfb48ab3c3872ed9228aa689e7b5cc25912a7eb1d97ca25c0a3395b3c4b27"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6264/magpie-cli-darwin-amd64"
      sha256 "b4fb99bd9801391080786d80518375a3f0766ca1b0baffc9d608daf0acfbbcba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6264/magpie-cli-linux-arm64"
      sha256 "48a9356b97555e76b2c09a9124664b967e977a7bbd35eb824dcdafa58b223a61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6264/magpie-cli-linux-amd64"
      sha256 "f8aa5d763c3351d8189b0d855a5df5cd880de1a0b0c1bd9f08d64065381362d4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
