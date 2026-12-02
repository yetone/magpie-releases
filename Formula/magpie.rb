class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5361/magpie-cli-darwin-arm64"
      sha256 "3ffcf988ca9818e4012174e9c31b1a322156010f95e7c5dfb7cf0abf8799dd5b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5361/magpie-cli-darwin-amd64"
      sha256 "70284d4aeb6b0ee6392774b2c108d7dc6f5d99ec8ff4fee44cc36b9bf560acb9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5361/magpie-cli-linux-arm64"
      sha256 "057abcac9712bc4b03e1a88d607726d9bcc2ca7c45d2f6ed713b3bfad2275db8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5361/magpie-cli-linux-amd64"
      sha256 "f634b54398d27ea38d6a72bbb9ebd7fddc63ef1940d84f1aa7bba7324a2b8aa1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
