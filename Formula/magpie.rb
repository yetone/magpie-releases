class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5184/magpie-cli-darwin-arm64"
      sha256 "8f01a20aef0df0d51f4d12cbb3e3ff02fea72016407d8b3badf47bec848f6394"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5184/magpie-cli-darwin-amd64"
      sha256 "9c3dc19fbbc1df38f91ef52ec48ebf7d38d3edbdb4214ebb05e19a2bcf8302ce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5184/magpie-cli-linux-arm64"
      sha256 "e17dd3ee5efdef3d74b261e6db6bcb7c9277c2aac981cbd06b36b3ff7de84a44"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5184/magpie-cli-linux-amd64"
      sha256 "3bb8d4967a18ca3050dd98e799083b2cca4c14d2c50a02fabd7aa1c97210d4c5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
