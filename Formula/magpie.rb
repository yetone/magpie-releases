class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6371/magpie-cli-darwin-arm64"
      sha256 "e51ce510c3980c3a223c03d1cd063adf9fc61e22997553c6e8c052625723fee6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6371/magpie-cli-darwin-amd64"
      sha256 "0d61f0a96d0233dca799ac3152eeb94a3bbb2ebf9a208c87b9fb09f46cc9e31c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6371/magpie-cli-linux-arm64"
      sha256 "e26fba3554cdf2da12d98c81d820c13f22c1c27dce473e919f7c417ec75b36dd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6371/magpie-cli-linux-amd64"
      sha256 "7885f196dd0778e4d608a5b945883bf50e3ea35e6b8de86a60d51c0f3f70a122"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
