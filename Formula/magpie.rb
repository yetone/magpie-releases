class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6243/magpie-cli-darwin-arm64"
      sha256 "b48c9bf81e56215d512aff0df93bd15ac70c6c2058bbd294ab81efb19ea96591"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6243/magpie-cli-darwin-amd64"
      sha256 "e3d8fcff17975360614fe27fa0dfa10eac9869e888993f670965d2a72a8f528a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6243/magpie-cli-linux-arm64"
      sha256 "2895a2619e97c689d2bc53454e2ddcb5fd6ae76d71432ce34c134df36ad5bd68"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6243/magpie-cli-linux-amd64"
      sha256 "e1103c48b5fec1562110a64928aeb9fb5ddb463e184f2c4c7b35462804a7f3a2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
