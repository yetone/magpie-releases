class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6967/magpie-cli-darwin-arm64"
      sha256 "386dff768963d0f84cd91cd8c0f5ddb20c2f60d999e3b92842652861a7599141"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6967/magpie-cli-darwin-amd64"
      sha256 "a3d8fd5dd9b3ffe799b6b7b52073580891cdedd0c6b41e4cb94ccb5538f51de1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6967/magpie-cli-linux-arm64"
      sha256 "4284c03f4696d1b8b1a6ea37ecd984cfc0f617287ad32e9c3671f5f3719ca886"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6967/magpie-cli-linux-amd64"
      sha256 "b521468f4cfc419ed38aab9077853834e0ead43910142f943c86a6fc10b33131"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
