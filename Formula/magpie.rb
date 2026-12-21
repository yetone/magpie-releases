class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7025/magpie-cli-darwin-arm64"
      sha256 "5ed9f9a02f87bbf84cfc1ed644b05f56cb7bc23c8d298404a10a13aaaee76da5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7025/magpie-cli-darwin-amd64"
      sha256 "c0d44ef089cf47b699ca27f5825aeb7c49e5d5c909540f3ba80513937df7aec7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7025/magpie-cli-linux-arm64"
      sha256 "d9f8faca4a4cd4ce7f26c0fdac82554b00e5044b6f53fde1c504c4c310efb010"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7025/magpie-cli-linux-amd64"
      sha256 "5ea2f30089a4c10896839b7f569d540c37d2bb784f4a3d46a9e95d5c2f2b2959"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
