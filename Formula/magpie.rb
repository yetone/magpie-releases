class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7308/magpie-cli-darwin-arm64"
      sha256 "91b3d1500da55e6050d48c981b5faddb8f402cf128cd1d6d4cc6b3bb62c3439b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7308/magpie-cli-darwin-amd64"
      sha256 "7bccc0586e02be94c85fd4264e6fdf65e2f9bf7c98f3dbb261edda5da57a32e8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7308/magpie-cli-linux-arm64"
      sha256 "2d65a9bb98d48f1b9e7869bc94ca527c77068ffb93f6d15762a915baedfc8bc2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7308/magpie-cli-linux-amd64"
      sha256 "5b55f3ebbcfb24e05f94c53685c68e55e7727ed7766765e5148c2bc9fa3bb63c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
