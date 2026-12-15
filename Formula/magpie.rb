class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6590/magpie-cli-darwin-arm64"
      sha256 "bf0a7e16faccbab428273dc3ecf0811398ba7e4c4899cb68284bbc13a48eb4d3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6590/magpie-cli-darwin-amd64"
      sha256 "3e575d52e99d79e4d5102b6308f8f488a62c0076f7c30c0d3d48a9ff560810e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6590/magpie-cli-linux-arm64"
      sha256 "a34be8717199f011aa0aa2f1e83625e7ffd17fbd37e75c51cd7c08bf14532029"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6590/magpie-cli-linux-amd64"
      sha256 "cb5cc5119ab3983bba2da9bfbdacf4590b80cfee5a0be62f65473842940e1ad0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
