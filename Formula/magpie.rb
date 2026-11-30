class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5150/magpie-cli-darwin-arm64"
      sha256 "0adad3b3055acdd1f963e1296edfcf6f3343535f3886b893ec9c9f9bd6cf867e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5150/magpie-cli-darwin-amd64"
      sha256 "3cfbab3e3d2cdd0f27451c9da7cdc3c321f817107b8039030f93c5e419288d3d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5150/magpie-cli-linux-arm64"
      sha256 "cb27c401c247c77233d1ff32d4c4002f3340690ee308d9f4269af43705bf1800"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5150/magpie-cli-linux-amd64"
      sha256 "670b6670f09d24bd692f63216a878de0f25fe82676f9309329d4fc280ade0407"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
