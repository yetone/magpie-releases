class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7169/magpie-cli-darwin-arm64"
      sha256 "92318fca7751ef46767b1164c7450b7e5eb6a157ee19c0aca265c8a43fee7a4a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7169/magpie-cli-darwin-amd64"
      sha256 "7908704d052d97219c2d139232ad713ac792f055a17589b2d04b5d2f097161db"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7169/magpie-cli-linux-arm64"
      sha256 "1fc74b40dcdfa5e76823c054fcc2c0e86f7760b18c3aecdfc62bc7e70de36333"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7169/magpie-cli-linux-amd64"
      sha256 "8c0354a7d60dfeebc2449f4a262a1b52d9f057567d641e4bc36660d013e00ecb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
