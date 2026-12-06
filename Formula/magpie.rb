class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5825/magpie-cli-darwin-arm64"
      sha256 "e3f1f4dc599abec8fa8b3b2e7df22634ffdd362e0d9d1b0dfe72b45cfe694818"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5825/magpie-cli-darwin-amd64"
      sha256 "a6bf3904ffb3553985c9e72333e59033d5fc7ee9b155f33c4d48bc59e74c8948"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5825/magpie-cli-linux-arm64"
      sha256 "e100a386e563f16b12ace15a182b56abbf475a56d07fcedd020c6f66b3e543bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5825/magpie-cli-linux-amd64"
      sha256 "943769f9a5eb17bcf1f845bec0094640b0cf2a0ed9e9215a428a864a511919ff"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
