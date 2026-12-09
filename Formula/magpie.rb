class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5999/magpie-cli-darwin-arm64"
      sha256 "9539ccbf8dcf8e2b8cad9363bce011c48220dd4b7f56833e5641293107832c38"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5999/magpie-cli-darwin-amd64"
      sha256 "1ead4e78fc46f590f8fad79e9034d76bf2309459c5d9ccae58ec3b0398ae62f0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5999/magpie-cli-linux-arm64"
      sha256 "6dfe049b787638b96ccd858a472ecc259a1569555681ad6dbf0c738abf992da9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5999/magpie-cli-linux-amd64"
      sha256 "97ed108905bfa747cef36aa8e13a09a20788f0a1b50d066a47eb987cddb7a654"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
