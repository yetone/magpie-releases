class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7304/magpie-cli-darwin-arm64"
      sha256 "3bca5f132c7da3e22a26c7bd2bc036fcb47c7aa2a15f331cd524fb62f086be9f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7304/magpie-cli-darwin-amd64"
      sha256 "359b8947bf9b2d6cc47beecf573694492ab52d2bbcf8b59ee52438b415e22e4a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7304/magpie-cli-linux-arm64"
      sha256 "efa03862aacfb86f3bdd021be39ad76c1b82b60d63eed047fa58a6743a14486b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7304/magpie-cli-linux-amd64"
      sha256 "843743f4bd1aebf92afc87b2fb350ac4ad0590f4e9bdb880da1f003e12bb3dc9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
