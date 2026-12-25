class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7630/magpie-cli-darwin-arm64"
      sha256 "9b45a7aa9a3c0422e12b12a54fe7b074a893bc12e678b7c80a5d85e98452cfe0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7630/magpie-cli-darwin-amd64"
      sha256 "d16ac3087d609a7896306e325e7da120fd64e90bed977f00ccb61e82801e0aa6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7630/magpie-cli-linux-arm64"
      sha256 "7523f7da58652d4c55baf31cede61db0231b7dc2a07fde6992dafb42f0326654"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7630/magpie-cli-linux-amd64"
      sha256 "32d548f0769d2f38a7e521d6f1e0af73c8185cd3ed6044b24461b91740a1b6b8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
