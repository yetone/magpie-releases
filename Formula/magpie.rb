class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7282/magpie-cli-darwin-arm64"
      sha256 "170bb1b326c24de3f65a0cce57b0cae41cdee4114082c6ed2ea3884c41497708"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7282/magpie-cli-darwin-amd64"
      sha256 "c4a701ceb00e80bac78b854634309249eb288ac989e4f752dfded8c08d52f32f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7282/magpie-cli-linux-arm64"
      sha256 "02e2f30932b4e91cde81479e2c008b3bf947e6906be2511750fa9f91bbf61a66"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7282/magpie-cli-linux-amd64"
      sha256 "6e57f224ad233445b9eb61fd83576be21c145febfaa1a9e6be771f2136ea0d12"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
