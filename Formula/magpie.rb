class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5635/magpie-cli-darwin-arm64"
      sha256 "6838d0cf9f50fc34ede3fb5669b8ba82ad59908380f44ae93b7fb54e578dcc7d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5635/magpie-cli-darwin-amd64"
      sha256 "352804ba089a9ff66d26d094359de8d23e59b93e77c92d81d37fdacdf6f036c6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5635/magpie-cli-linux-arm64"
      sha256 "572067af4117cb2edbc439bb7dac28d75a5eca1984fb130b0f3dd49e013ec4d2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5635/magpie-cli-linux-amd64"
      sha256 "e4550900e29fe3f75a5f8fe4f5c1f6e89e904e81aea565a38f6eeb14ac06dd23"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
