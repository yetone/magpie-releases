class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7082/magpie-cli-darwin-arm64"
      sha256 "5776a00ebb6cb8efc6895c45858316fcda5cc16d8fe71e9746e55746879d6611"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7082/magpie-cli-darwin-amd64"
      sha256 "89c62447c53b40e964a66778d23de2603b0f828a8235f6b7b95c70cc3fe7083a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7082/magpie-cli-linux-arm64"
      sha256 "9d3736154d89da8343401587b5c4c867a028511280355b98fe71df0916cbf980"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7082/magpie-cli-linux-amd64"
      sha256 "f53bbaf933eaa38c892d3925701a3058b4cc6263885c9618636433b674d17446"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
