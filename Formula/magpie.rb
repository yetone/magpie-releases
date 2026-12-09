class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5995/magpie-cli-darwin-arm64"
      sha256 "ac66d3c4aa93a1e6a68cbf137841df55d6505b398c71fd4decf00c9123c0f334"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5995/magpie-cli-darwin-amd64"
      sha256 "1fa3b61fda1dc1fdcce2d970c0a9e6690739cef4dec9e9a32e9aa03f6dce2eab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5995/magpie-cli-linux-arm64"
      sha256 "55a089b98cf04055c71596aae5d914d7920163693144735c289d854a272fa441"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5995/magpie-cli-linux-amd64"
      sha256 "331a29fb4c2e05f1bef7f2a552f09ff4a1ba37cc09db7a770db3fc4facf985bb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
