class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7620/magpie-cli-darwin-arm64"
      sha256 "b4c8cc67db604985410ec19d8499f3e3d4e67ffe275563a3956ba19d90797b4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7620/magpie-cli-darwin-amd64"
      sha256 "2e8156eeb499151f1b709386881e50418821e2442ff957b9522c0f78b6c04f89"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7620/magpie-cli-linux-arm64"
      sha256 "4cf0e6a7903f9aa867e10655e74281394420c3b7b86cb5e35ad37ca1d5bad23a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7620/magpie-cli-linux-amd64"
      sha256 "91628dcff577deab4bb16f31e007f7bd0622baed216d71b86a8cdb7ebbe0f902"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
