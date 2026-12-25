class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7628/magpie-cli-darwin-arm64"
      sha256 "398cb6d176e4293d87a1549eddded5e98563ea76000f4472a71f9f887810c22f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7628/magpie-cli-darwin-amd64"
      sha256 "5a8781745be4a0ae4c68266ad4addbd00794ba7cbe827c30458b60f88b749914"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7628/magpie-cli-linux-arm64"
      sha256 "b9d7c8f8ec575f07f4d9123bd1bbdbd1a67586d63439e69f14aa89098b05c93c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7628/magpie-cli-linux-amd64"
      sha256 "9d70ca8566576c8151be2051ae1c5aa085427e73baa881193f28d6cd991e709f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
