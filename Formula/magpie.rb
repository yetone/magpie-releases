class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6259/magpie-cli-darwin-arm64"
      sha256 "6c1b98d08a93956db093b9b4bd310c6212a6acbbde7de106730d1c2a019aa600"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6259/magpie-cli-darwin-amd64"
      sha256 "ce63db5e342c1a9253cf889a441511d7d7ec507c912d3342c411bfc8830697eb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6259/magpie-cli-linux-arm64"
      sha256 "13f5fcab6518c208b6eb7387ac29a07036dda9a55b905792d85b097f71e0ca0e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6259/magpie-cli-linux-amd64"
      sha256 "a436eddc1a0886c6902576abb8a7042a7f902f15f6e397b64b9776b9ef78e9b5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
