class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5135/magpie-cli-darwin-arm64"
      sha256 "4bef4dac28a2b27227e4eec9f79671d95321e7fc1c3c09b1083684dc695f02d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5135/magpie-cli-darwin-amd64"
      sha256 "d0d65201859b8f4c90f36ed2a63f776bb5ed46288d7578d2315ce915b0fe9421"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5135/magpie-cli-linux-arm64"
      sha256 "64a06868a6d85467eba5b58b900d22968bbc772ac330aca62773f3cf97cfc320"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5135/magpie-cli-linux-amd64"
      sha256 "439382da1d1f775708c70088c60adc3186d673a44f26c2981096f18d24543e66"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
