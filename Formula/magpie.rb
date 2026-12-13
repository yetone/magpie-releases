class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6344/magpie-cli-darwin-arm64"
      sha256 "f887b2fec0e91221b540ca17c231cddf72b5bce3a68bdf398232973daf4a9583"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6344/magpie-cli-darwin-amd64"
      sha256 "d8e8469cf2f8c1488079208dc9097daa2c38452e4b0784acf4334080427c14d8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6344/magpie-cli-linux-arm64"
      sha256 "020b2f2d584deca5e4259fea2e9a5e0813665cff5589cb0be045d74bf5b86113"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6344/magpie-cli-linux-amd64"
      sha256 "e1e7473c5a477665bb851934388f3aa6d83efe7735dd9c811309591689fd8a63"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
