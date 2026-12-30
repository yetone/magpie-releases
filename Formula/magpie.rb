class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8056/magpie-cli-darwin-arm64"
      sha256 "8e81cb7ff17bd6644711a23ea1e690227e8267f2b948c6a2d64b0b4b70d31701"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8056/magpie-cli-darwin-amd64"
      sha256 "7a010e991aea33128ecda4f8c439ea30176e28d8fc1bfa13c3a36f50d26fe6b5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8056/magpie-cli-linux-arm64"
      sha256 "109850b1403513809ae75bc380baec46d72f010f56b2c3ccace7cac6bf4cf0b6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8056/magpie-cli-linux-amd64"
      sha256 "bc68fc790ca5d3749ea488b27fe81f8d4eeae0c57e5281bb30d7bb4b3ac632f5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
