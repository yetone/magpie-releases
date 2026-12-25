class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7627/magpie-cli-darwin-arm64"
      sha256 "ad83c7cb101d497df760955545e2ae6c5eb32c696d3705555ac8f2af41f8b3d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7627/magpie-cli-darwin-amd64"
      sha256 "8572ea376180f09216eaee3d9cdd7f233d7bf68650654f48d6d8f3b6061ea635"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7627/magpie-cli-linux-arm64"
      sha256 "c8c9bcb894785e68285cf5efdd52e840dc7a95d69162cc18ed2e094e29fbc511"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7627/magpie-cli-linux-amd64"
      sha256 "9140a8043cefdb57231ae2a8ca9215007a9ef478d3dbb15a118ca8863bf80ecf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
