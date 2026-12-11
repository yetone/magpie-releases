class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6225/magpie-cli-darwin-arm64"
      sha256 "540af44a842665455c287caade5251298da377849d5352d2af1b24074266361d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6225/magpie-cli-darwin-amd64"
      sha256 "d06a424c69f6749b64b7611216f822382348b4d56bdcf904229dcfece068eea0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6225/magpie-cli-linux-arm64"
      sha256 "431377904f7af0cac59c19d7998b97364a61bd7c376f206ed07abdee3f3bab2f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6225/magpie-cli-linux-amd64"
      sha256 "f377d01497f33d4d3b19f9e1ef378e778adf72ddb6bb22c90d83e44a92b7d86b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
