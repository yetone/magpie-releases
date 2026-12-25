class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7654/magpie-cli-darwin-arm64"
      sha256 "34737a593d136e6772ea1c65a0982f4cc60a7149c4ee81625f8d02b1e9059b89"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7654/magpie-cli-darwin-amd64"
      sha256 "acb31a15cc01cdd1d26b1001e6003c52386a57cdfec32f55d73386bf28093724"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7654/magpie-cli-linux-arm64"
      sha256 "71f5a69f4a93b91301f9850691284df7a1f6d421e254c1a8bd9093a3600fdfe9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7654/magpie-cli-linux-amd64"
      sha256 "fd2f0e49f67238d16cff562b2516869b11232a06717bf404449065fa8b058e6d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
