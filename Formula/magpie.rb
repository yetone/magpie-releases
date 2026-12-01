class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5310/magpie-cli-darwin-arm64"
      sha256 "0a1c7116b4bfb6d92ab9d548b4ecdc5bbc9a42cda3970db94bce2a005c2d95a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5310/magpie-cli-darwin-amd64"
      sha256 "66fc6e90203b71c9400dfb048b8160803d4200ed270c787c6a824a04fbcb91f9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5310/magpie-cli-linux-arm64"
      sha256 "8b430dc1aab6a9f89c42286721d4f831727c2d75004914ac2d9f457eafb1cab3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5310/magpie-cli-linux-amd64"
      sha256 "15cd390ff40f44faf5132d95172af2206731f2f9c24e86e318fad02878787a9b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
