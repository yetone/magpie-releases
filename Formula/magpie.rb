class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7106/magpie-cli-darwin-arm64"
      sha256 "44362b27f4d2033f4ab5691dfde6e3c8dd8502d477ac70b794ef38996d7dc337"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7106/magpie-cli-darwin-amd64"
      sha256 "5815f1ff9590b663391819b3a660fe19899a93c2b3532a5664ecc26d19c0dcb7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7106/magpie-cli-linux-arm64"
      sha256 "b5510c6561af1da346c5f3338112b25442ef0b1704d52701a49aa18dc635293d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7106/magpie-cli-linux-amd64"
      sha256 "ce6644fbc760bd62349d5c5857beeb55f8b5231e046953cd152fa427b6cf0283"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
