class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6733/magpie-cli-darwin-arm64"
      sha256 "13a546bad4e8529451eb2447057625cbad9f8b0cd829ad144b3d2f628153644b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6733/magpie-cli-darwin-amd64"
      sha256 "3255a0d4150e990ef46ac9d27c8d4c740c6ecbd8e84d5ce6fb328c2d95f114c3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6733/magpie-cli-linux-arm64"
      sha256 "1ae8e24e2cc549f68dc82ba2199ef90f0db821ad7f4a7df4bfd98492bafdfaea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6733/magpie-cli-linux-amd64"
      sha256 "45552b38ae902ee142a30a4c122cf0b10adc695b1bf0f59733f5bd9d25d5cff9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
