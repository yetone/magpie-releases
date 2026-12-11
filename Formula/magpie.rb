class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6169/magpie-cli-darwin-arm64"
      sha256 "a1a3160030d4fdd40425d853527f029667bb202ef59f735ee944c3448d7c8ef7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6169/magpie-cli-darwin-amd64"
      sha256 "9851d67cfcaba1b7fb9374be76b26760d03e421dfb6ee28e1531c5b8c2fc7c2c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6169/magpie-cli-linux-arm64"
      sha256 "b0e2887b9360c66b5e3db5c536e4fae6662a3ad6d1bd3b06b9440fb41e9d5d93"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6169/magpie-cli-linux-amd64"
      sha256 "01416d62a04b1ac23fc69bd5ed27c813ac8cbde3cff4c4492d999061f5bbe772"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
