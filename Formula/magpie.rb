class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5900/magpie-cli-darwin-arm64"
      sha256 "fbd83c5578a8ea5c8a2851d805285aad329175e2f0954f1e7ee1b7c8fccd5728"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5900/magpie-cli-darwin-amd64"
      sha256 "4da8a4c58fa0bd3dc7ecd32db53dc5114ab3a6a9e039b7db9d2ebd559d037ede"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5900/magpie-cli-linux-arm64"
      sha256 "614730d4162beee0793424bd9b96af97b69db26b2d24d3ded1d551b92ce65447"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5900/magpie-cli-linux-amd64"
      sha256 "e521e0a7b11cf610b91cf8ede31da17e453e699ca165efa98d12518baf68fa95"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
