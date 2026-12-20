class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6978/magpie-cli-darwin-arm64"
      sha256 "f6f0b6e2d54d507ba3ab0bd88822fb2a21c837af18ea037c5a939eec7413f323"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6978/magpie-cli-darwin-amd64"
      sha256 "f930c81d3b7d9997a339dc3996c3e1d18aa3ae74617674ddb0f4e07a85a246b7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6978/magpie-cli-linux-arm64"
      sha256 "7c0b5579a33c64c44ac1dc9507a129601672db48da490144f297b30c71f16b2d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6978/magpie-cli-linux-amd64"
      sha256 "907fe4d297d21060cf8ff59c9302600b0acc82afc61f0397439d64f5403dc0b6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
