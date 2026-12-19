class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6812/magpie-cli-darwin-arm64"
      sha256 "9f33b5551f7478b2fecde95066c3b89a5d102e46f63a8f1ed8388a347c33ced3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6812/magpie-cli-darwin-amd64"
      sha256 "3bf95e7e79c9b80b7e1dabdeb6b8d2d34c24e0ecc8763b7a7e4f144b1e2909c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6812/magpie-cli-linux-arm64"
      sha256 "c2e7302827f03703f1b188d0afdfed97d616affab0217ec6d6701e059eaef414"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6812/magpie-cli-linux-amd64"
      sha256 "09eb6e93c3366f13649dadf1ff13950d41b7fc325deb54e483f8647088af77a0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
