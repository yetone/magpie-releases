class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7055/magpie-cli-darwin-arm64"
      sha256 "aea40eb223cb7defbc68c1c504d3ab6c06e17cedab7ec69c5f7c225a0295f786"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7055/magpie-cli-darwin-amd64"
      sha256 "3ee5a86ab82d8ab9d80c2c9d6421cd14f0d9b47eb7bc1d972cd489212460faaa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7055/magpie-cli-linux-arm64"
      sha256 "a0ab51b6c2e38be8d993542234fe822a69db1fc230b22bee158532626ecc89e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7055/magpie-cli-linux-amd64"
      sha256 "9d1504e9567c9fc6894b4d76587b0495400765e2121199f3ac8ed76822a74f51"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
