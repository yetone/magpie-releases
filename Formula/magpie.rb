class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5249/magpie-cli-darwin-arm64"
      sha256 "dee675e83772bda331576e01202ab0b9e5ac9762f8de7c3551b80a1937e12d2f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5249/magpie-cli-darwin-amd64"
      sha256 "a1988e43ced9757906d9cf81f2a2346c251bbeb76a31fa1679bf3f4f48961f2e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5249/magpie-cli-linux-arm64"
      sha256 "0f884f1c217fdfb45140823f2f604bda3a16037aa58c4c4ba2826dc3ffe1952e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5249/magpie-cli-linux-amd64"
      sha256 "5a6c3c8ac95b62ad6dafa1b9264ba75fb519dc92958e8df4e2d1ca326d1ec9a0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
