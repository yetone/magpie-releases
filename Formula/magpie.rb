class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6306/magpie-cli-darwin-arm64"
      sha256 "989389059eafcafd440cc7ecdee8f3c88fa8100a90d283754dff538f6f85ad84"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6306/magpie-cli-darwin-amd64"
      sha256 "e1a0f0fcf9b4b8b97bf01040b374398f35cf50ca4f15429c55aa383017631547"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6306/magpie-cli-linux-arm64"
      sha256 "f472185a85663655a2b2833692afc60e9c5d889946099efe1ee92fa04074efa7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6306/magpie-cli-linux-amd64"
      sha256 "2b16e7a4c405a64131dff512b1011f6ef8cb461b7dfffc74b6e9b70f0b68fdd6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
