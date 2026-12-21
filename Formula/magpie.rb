class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7014/magpie-cli-darwin-arm64"
      sha256 "5c4dc9f905838833992ed2ad4d4e908a7a6d30867f85c354974669dd837db16e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7014/magpie-cli-darwin-amd64"
      sha256 "afbe1c7b669526ff3954c600336d4c2258eea1facd9492557033affe36436549"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7014/magpie-cli-linux-arm64"
      sha256 "a27f98d5e3fcf911dd126ece6cb1a224f42fd701e86b2854199cb9831290a01c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7014/magpie-cli-linux-amd64"
      sha256 "d37cfda9460e88ebba1e4dfca0ee83f70f359d3e123e2854c7975cba8c418cec"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
