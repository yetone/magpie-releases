class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5558/magpie-cli-darwin-arm64"
      sha256 "9a39e19892cd0ae82dbd81f742fb44ed0a280c4ebe6094848435fd726f619d76"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5558/magpie-cli-darwin-amd64"
      sha256 "1446c65f6c29220850712a84af29690254dce92c17f9752b085c1dde2aaf2142"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5558/magpie-cli-linux-arm64"
      sha256 "682815731b31d6577e4e4ca4f42a8835f3b2c6316405bd53f206e8f13d2d5dff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5558/magpie-cli-linux-amd64"
      sha256 "4400d22e9b0d2b006bffe1f7e7f731c720acb8427f60272c3c14cda4cb0ad573"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
