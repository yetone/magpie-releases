class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7236/magpie-cli-darwin-arm64"
      sha256 "fe344321eaf5508cc2bd40f9899089319f2a86cfcbfa0d834ccb07cc9715f974"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7236/magpie-cli-darwin-amd64"
      sha256 "ad9e38937ae0e702bd2b9096317b756a27aef80a2f30d8e90d9f03b5699ca4f0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7236/magpie-cli-linux-arm64"
      sha256 "bc995f38466b839c0d9e32e2c26ea8c7c571e23dde6eaae7844e23fb9176ea67"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7236/magpie-cli-linux-amd64"
      sha256 "9a61e784a6b6dc6d6e1865f84a3f0e266de309ddb1503bb31f8accb4c1c64479"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
