class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6528/magpie-cli-darwin-arm64"
      sha256 "fb40c457ed892fc0450807e716a8555c2118291a9b0d6eca131793c9b19da1ca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6528/magpie-cli-darwin-amd64"
      sha256 "b813cb14548aca3f9b18e978728c3f51a31c26b9ee1a482b4e772acca6fbd5ad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6528/magpie-cli-linux-arm64"
      sha256 "ee2d660746fc8f681ded1c701996def0952e6324d0d54a60ce29a7d08ec5bbda"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6528/magpie-cli-linux-amd64"
      sha256 "7f5f65fe988841fef177dafba407329940ea9ed33dc22d2a7f19df4042166c32"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
