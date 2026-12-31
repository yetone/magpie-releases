class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8111/magpie-cli-darwin-arm64"
      sha256 "d791f45b75d9f7924e2c05e1f2de2658624183cc4d07208f9e75c38884ec4bd8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8111/magpie-cli-darwin-amd64"
      sha256 "4028c8669cc25ce9b591a85fb26056fc1e8d2aa76339fa7722e17826bc9fb131"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8111/magpie-cli-linux-arm64"
      sha256 "7bd00bb0384d3fe3c3457b7143b8394734c38fa995cbf1e40148f69cab30e315"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8111/magpie-cli-linux-amd64"
      sha256 "a00a96f54d689392fbc5149dab06237c4bc541cdc9d46239afdce55119ceb180"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
