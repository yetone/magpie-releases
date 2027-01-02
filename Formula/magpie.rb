class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8245/magpie-cli-darwin-arm64"
      sha256 "a0d8d4d0d865de6ca3274ddde19f94ee2bb7fb5d99d5a94f5b8a5251c99ce867"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8245/magpie-cli-darwin-amd64"
      sha256 "fc76a712552d9f0b20ca873554abbe2918899155ca7849ad626fff0e39e15744"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8245/magpie-cli-linux-arm64"
      sha256 "d7437b09743c164d9c8947de1855b14a6e2c8cdd6aa5198929159a45540a62f4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8245/magpie-cli-linux-amd64"
      sha256 "458e5c2ec6928a5ead916323c427bf5b19babc509a4d216f39ffc4361705ad0f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
