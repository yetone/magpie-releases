class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7680/magpie-cli-darwin-arm64"
      sha256 "d29dabf5206eec40bd1b10c770c440b9c09028ae08cdb34d864a57e387f5ecf8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7680/magpie-cli-darwin-amd64"
      sha256 "0fa6bca155316768b284e7ca0d4465c5c584342a659ef5d03750ed0f1e2f5b7a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7680/magpie-cli-linux-arm64"
      sha256 "4470311bfe522b801bf7275d417dccc2076c22397cb9e63abc6e766228240cf2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7680/magpie-cli-linux-amd64"
      sha256 "ee4ef8acd532549992e2c731f6873e12a0a7aa1d4f80f66dcfbccacea05ba5f5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
