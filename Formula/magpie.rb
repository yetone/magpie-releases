class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8206/magpie-cli-darwin-arm64"
      sha256 "0cff2f378c3245c09cc7cf4de2fb79305e9fc8a5eda0d10724f114ed9410d03b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8206/magpie-cli-darwin-amd64"
      sha256 "6690aef32191baf26506be44f62f17b4ad058b7d9ff31af417559324b324a0e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8206/magpie-cli-linux-arm64"
      sha256 "843875f68ca1d3bc0a819ed63fa230c9f79e4f16d980b8f191912e764d0e64c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8206/magpie-cli-linux-amd64"
      sha256 "a90df54c4d8f719968d55265b94d17885a87c64c28d1dfad870814b622863bf1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
