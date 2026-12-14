class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6477/magpie-cli-darwin-arm64"
      sha256 "a9d9842c454a3b2b5017a1b734e698c3db8c3e70fa45b5f66cf216badab3de0a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6477/magpie-cli-darwin-amd64"
      sha256 "7fab9bcfc5960438a900ee6844275560418a1078cbd258d3431a1eae55137735"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6477/magpie-cli-linux-arm64"
      sha256 "0c16233fba70b95c2d3cc147064e3bab80a0728a0063974af1226e5418f33549"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6477/magpie-cli-linux-amd64"
      sha256 "6e86c5852e58a7af18b1dc1dc4574324505d70ef230b20dd77930a0f126254bb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
