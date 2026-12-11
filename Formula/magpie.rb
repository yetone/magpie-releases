class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6178/magpie-cli-darwin-arm64"
      sha256 "0753d766f8c96490a4a64203ba56c8db762c109dbfd53ff4fea06e9b841f940d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6178/magpie-cli-darwin-amd64"
      sha256 "9a3dcdcc57ce215410a0e5c9aa8606a050813b4799fc51b0eca424fd6a678f7c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6178/magpie-cli-linux-arm64"
      sha256 "b4c416a3dc70a329ace5cf50eb776abaa7a4f6d49cfa9d4ae46091cc663b9472"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6178/magpie-cli-linux-amd64"
      sha256 "5ee53297b8f71188a8afef09861cf46d70f7bca0b77cfaa00d54547fbe671b5b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
