class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7860/magpie-cli-darwin-arm64"
      sha256 "3d0130ff34e6b3ca5731073a2c126b50ef46a39ba86f0cb331f2f028883acbcb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7860/magpie-cli-darwin-amd64"
      sha256 "5c42ac1373309ce01922a455ddab438b9e9ff165b1fe8f3a53d3cf6b23866fed"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7860/magpie-cli-linux-arm64"
      sha256 "5cc2caf12c83b3734178bf012d11aa2dcc87a0813a2bacc4bdcb873cbda9db65"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7860/magpie-cli-linux-amd64"
      sha256 "dae679a610fd55c65edbdf314a8898d453b9f2095e6709de3a51f8141149f8e9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
