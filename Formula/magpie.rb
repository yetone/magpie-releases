class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5831/magpie-cli-darwin-arm64"
      sha256 "c7e9f62d07850a9f9fba6b51c3f0e934ac868d56345a2e9eccb52a1600d022db"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5831/magpie-cli-darwin-amd64"
      sha256 "5af735c0bbe2a2b30aa496185d7a2996279b0c3c0dd0b11460fefcf3510df51d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5831/magpie-cli-linux-arm64"
      sha256 "7980c883fda135cf057516029f918b7c41d151ee50312ca4f454fc9f24e892eb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5831/magpie-cli-linux-amd64"
      sha256 "3b762543a8b3d8f8f17bfe01c655994c36d1545cbcbcbe3ee55f2c22931c8140"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
