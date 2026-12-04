class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5681/magpie-cli-darwin-arm64"
      sha256 "54d9e310bf26c6a7016279e814e614f83bfc00481cec56739b908a10a3b46143"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5681/magpie-cli-darwin-amd64"
      sha256 "e963a4b2ec8f092cbe1dfe47008eaa12672f759201d1f8ad0f6d27373831ab67"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5681/magpie-cli-linux-arm64"
      sha256 "04fb43e8c9852c22c0787873671e5b72ea607b609b0d1aa324ca6e9cae05efe4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5681/magpie-cli-linux-amd64"
      sha256 "549387b9720a06ac09027834e1dc377659db355b313ca5ac7dbbb8b0980be3fc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
