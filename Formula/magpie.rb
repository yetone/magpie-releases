class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6941/magpie-cli-darwin-arm64"
      sha256 "f7ba90cbeb9cfc63ab3ec59be820c97937402ed26a3027102c0e02b22e623031"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6941/magpie-cli-darwin-amd64"
      sha256 "1afec3668d489552836c1a17e74496cd5e0c3efdbd9e61bad1c96cf888d52e52"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6941/magpie-cli-linux-arm64"
      sha256 "cd32e042822d12de676b64cec18c896d7aa153f52a726733bc54c65af2ffb207"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6941/magpie-cli-linux-amd64"
      sha256 "160c6868875a3861d10475f21ab2c7385c5bfa9c258b10c4a988efe748339200"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
