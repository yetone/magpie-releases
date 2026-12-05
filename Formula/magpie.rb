class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5741/magpie-cli-darwin-arm64"
      sha256 "60d465842df82d4b3598163bf61126b50250e7dbe1ba10fc420c548c84bdc551"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5741/magpie-cli-darwin-amd64"
      sha256 "dfc50b0951999f225987fc6e98d302601087ea9e4fdd7b3d03a52674e2d6acd7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5741/magpie-cli-linux-arm64"
      sha256 "9a68b098b9dfd9c5d613793d9b3f67a08ef055e4a750aea8d98f301f23e64e40"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5741/magpie-cli-linux-amd64"
      sha256 "55eb5a0f9e1c2b6bd215751c264b0d84477b236e492b20106d8bbf673fad8696"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
