class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7899/magpie-cli-darwin-arm64"
      sha256 "895dbafe34c3d3c451c8ece5625e6d23b387c7faf42dd3d63abe7432fb157b57"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7899/magpie-cli-darwin-amd64"
      sha256 "bea6da1555b906539823495c03053f81ec3c8078d5733cea2de830ed80ec7c80"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7899/magpie-cli-linux-arm64"
      sha256 "9113cd72bfca47243322f881b8529dfb0aa7ebc9247cb0bbd4d0afba8c3cdb13"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7899/magpie-cli-linux-amd64"
      sha256 "ffa3b190bea5c1ad86bb2e369cead2234b2e8a04826b33c90c5f768b3b341cb4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
