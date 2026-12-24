class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7519/magpie-cli-darwin-arm64"
      sha256 "3c2429b23367f29ec9003e7eedd284fdc933865ee8a52b927b17ac1facaefd4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7519/magpie-cli-darwin-amd64"
      sha256 "88ad4f97460696506e8ae4ea5280719a328412a0fe40867f2f05efeba1d059e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7519/magpie-cli-linux-arm64"
      sha256 "2f7028e3797292da3a0e3422e017972c0a96eb0787acecb19155863f92617210"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7519/magpie-cli-linux-amd64"
      sha256 "8d905f99d9f0c20899b0538d36cb9958fe2a06680cc8e2e8db883f8f87e4cfa8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
