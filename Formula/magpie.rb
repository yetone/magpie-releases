class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5450/magpie-cli-darwin-arm64"
      sha256 "267a0e99d374ce4c7881687ff314a3419df487f1a8d86611986570aa4cd30af0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5450/magpie-cli-darwin-amd64"
      sha256 "b39476fcfd96a7c1c51952eb0dadc1aa4db5cf9e131e9a834c7fa1b1b603eeda"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5450/magpie-cli-linux-arm64"
      sha256 "4e450f7f8b70727fb8246b4f105fcd74a7ca84b18ceeccd92d9095771b2a39bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5450/magpie-cli-linux-amd64"
      sha256 "99595587e5341958ac4f72c8f5d2b4d384d6b6d379173d49febeff3a457e1490"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
