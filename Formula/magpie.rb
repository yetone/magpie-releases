class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5277/magpie-cli-darwin-arm64"
      sha256 "e3873fba5045ff57d3bab9bba7eb276bcbce0a48cab3a4fb8af5fe2eebba9318"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5277/magpie-cli-darwin-amd64"
      sha256 "8b8c7bea36046714bfd78e8a01df75347c6281e4bd9e6dd7170890018781426c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5277/magpie-cli-linux-arm64"
      sha256 "596d14184c16c360a2669f85ed09d6d9a1fc662783009e15b52bfaac254deeed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5277/magpie-cli-linux-amd64"
      sha256 "e221c753ee588e56558e44a60aabbb7bf714244122dcbe7f162ce96ca7841ea0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
