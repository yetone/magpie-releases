class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5499/magpie-cli-darwin-arm64"
      sha256 "bd7789ab45981633896bf9343735f612e2a822d104df91c7980b942a0f61834b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5499/magpie-cli-darwin-amd64"
      sha256 "2c7652813e9b1901f25342e8e3f340abe5f665100ac731e40fb11a5f6fd3021e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5499/magpie-cli-linux-arm64"
      sha256 "e2d716ca5cf16ed29929b87de528e057bff27b9f3de925763384e5d4a98592ab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5499/magpie-cli-linux-amd64"
      sha256 "3115e1949d95723a2057e6aace022a7fa598e8037b4ecf858e6f5a57ce0f50a3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
