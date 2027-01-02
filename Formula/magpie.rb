class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8242/magpie-cli-darwin-arm64"
      sha256 "b12e6bca7a46950a65a860e32477c3e556481cae5161a4ffe6f9ff2ed31517ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8242/magpie-cli-darwin-amd64"
      sha256 "9572fc6fd436c128c0704386054f05d34e21d9e2fff5bda1d047300f3e58fb0f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8242/magpie-cli-linux-arm64"
      sha256 "08250b53b6d3be9f4da2123b311908846769f61d2e7c0c2ff39f52b757e5b6cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8242/magpie-cli-linux-amd64"
      sha256 "1fd8cecacb3251cf7ad9932d438b92056d552ae2f6eeb51bd4f0e26e2d0301dc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
