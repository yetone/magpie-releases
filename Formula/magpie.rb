class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5924/magpie-cli-darwin-arm64"
      sha256 "4c5c576687eb9b5de2c08fb420f0bb5edd758c50a095f10ec5cc67968eb5b3e4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5924/magpie-cli-darwin-amd64"
      sha256 "1651d0a4066593bcdd1342f575266896ac9442a18f4c7bcaea909471c207d25f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5924/magpie-cli-linux-arm64"
      sha256 "ee9f91609422c8443aeb59edfd53cd11e505f41aab2cbc25b897dfcf34edc6f1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5924/magpie-cli-linux-amd64"
      sha256 "4959484e7d277eabfdfbdeb99fa4a8f38fa8a255e815a068716b8430b6d9b203"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
