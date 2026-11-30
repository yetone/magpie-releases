class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5232/magpie-cli-darwin-arm64"
      sha256 "f2a937517b3b2e26dd3f53feb2b1ba899f4a44d4a6660627103ba52eee518e11"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5232/magpie-cli-darwin-amd64"
      sha256 "24e5e81feb2ecfc63abd1381aad86a5c9391db439fc2b44e908a0a1f5ebe758f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5232/magpie-cli-linux-arm64"
      sha256 "ee00af9281940857f70deda6dfbc3007e0f7e1c0e51537f2e2abd87fac036b88"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5232/magpie-cli-linux-amd64"
      sha256 "67b23641648969ecde6ec2adea30221105cd35eba3cc21528eb12c15393e6fb6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
