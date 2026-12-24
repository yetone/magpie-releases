class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7314/magpie-cli-darwin-arm64"
      sha256 "575655f59760c04368eeffe609c721246ff16d41adf651013670a4aff4272c8c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7314/magpie-cli-darwin-amd64"
      sha256 "025d2ffe3ee924ea520d4751b3a1bbe6303da407856212b693d207fc05dda514"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7314/magpie-cli-linux-arm64"
      sha256 "2899644db7e8aee1cc40ab155594bf6d742ee1af3cbdadccc7ff8c2cba8b076c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7314/magpie-cli-linux-amd64"
      sha256 "4175c35202b6496b638d66c17f3217271c73fff4cbd75767e2a5d67a528f11e5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
