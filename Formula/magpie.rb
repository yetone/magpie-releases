class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6594/magpie-cli-darwin-arm64"
      sha256 "e9b698995bcc8915d0da7d03ed8fe226c832f1786b3901b10c69d49acb4f2687"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6594/magpie-cli-darwin-amd64"
      sha256 "2a2a548402a9247827b4eeca072f41ca5a79004db7f2499b72f3fce75d323038"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6594/magpie-cli-linux-arm64"
      sha256 "e9cce3351d44b3a4bb1f492211ad9b996e2eda53aa1857eeb5a71ee19af15eff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6594/magpie-cli-linux-amd64"
      sha256 "e6c37791c186825593beef3a14d3ae79aeb22b57041941375a46298980b6c47f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
