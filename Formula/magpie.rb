class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7484/magpie-cli-darwin-arm64"
      sha256 "9490e1da44d988bab086eaf237cf45c7c32be71c207faeeafbd6290da2a561d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7484/magpie-cli-darwin-amd64"
      sha256 "4b77299df6954e6954a22716dbe997ab5387ccd9681b2f0c6376e01ab28158b7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7484/magpie-cli-linux-arm64"
      sha256 "4b6c4876acd31a14ca2d820333507401a57199291a17ad5edc729fe5107f10ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7484/magpie-cli-linux-amd64"
      sha256 "d40764e81e07218c0b54cd592717e45c553f79c48ec6f1a2aed2e3ceeca54d08"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
