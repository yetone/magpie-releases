class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7011/magpie-cli-darwin-arm64"
      sha256 "ef54dc9cda02132c99bff0ae780a8e95dd6c8d3b8ee2d6ba5c823658f502c319"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7011/magpie-cli-darwin-amd64"
      sha256 "362fa3e1cdd414c3ea648d9cc918117ba0b99456676031cf41624cfec14322b9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7011/magpie-cli-linux-arm64"
      sha256 "89b44f0bd6d83410d859fdd843e546c7eba71ad9a76b5ace2d70afbc28780e6c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7011/magpie-cli-linux-amd64"
      sha256 "c93dabb68f7aebd2e7c959d7fc7c432b7c5115970a5ad184019511fc37db5f75"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
