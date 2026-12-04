class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5585/magpie-cli-darwin-arm64"
      sha256 "fafae70d483ee52841b6fa907f71b22791c360393f48fd12f211b13d40108748"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5585/magpie-cli-darwin-amd64"
      sha256 "2f71c18e3b070d91c39099e12e332f9642b0c09219c51196df7d3252c513407c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5585/magpie-cli-linux-arm64"
      sha256 "ef8ffb89cf9b153cbfd942b8ba1283532d322ac0578f65fd83cb1c8d9434abc0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5585/magpie-cli-linux-amd64"
      sha256 "b65b85172e2d37977100cc851289f6fd9bb91fc25dcf8f4ea4bd3ef1a4fbd835"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
