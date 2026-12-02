class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5345/magpie-cli-darwin-arm64"
      sha256 "9c13b26fbf1cbd4ef4405c712a77e3132c9850aa4a652dbb6bc369daa4053780"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5345/magpie-cli-darwin-amd64"
      sha256 "dd1aa1b6109214121a2a21d5eb48f5a92a13bd11c6711fc02eda23457c55d70c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5345/magpie-cli-linux-arm64"
      sha256 "17dd89b01ac0f724cfabe0696f7dd914f6b174ca020d30eaaeb5b6df789d5bca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5345/magpie-cli-linux-amd64"
      sha256 "3a35f3dc4246fd57ab7eefb0b69c786176f70d589abc42c5629fb616820f64d1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
