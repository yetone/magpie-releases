class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7702/magpie-cli-darwin-arm64"
      sha256 "096bc361bf97b08f02245da0f6d9c536f0145a0aed18b2904229443b4f2ff4db"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7702/magpie-cli-darwin-amd64"
      sha256 "6c5976b0338ff5558c6bb35a47cce584fa7d2029005397e7d622c792b8aba854"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7702/magpie-cli-linux-arm64"
      sha256 "f59caeda2852ea33879bb1d0f70ce6473821769f3bf9d7e6e78e0352e68580c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7702/magpie-cli-linux-amd64"
      sha256 "9440ad439c157dadd158412771b8dd17abe46ef0f67527fcefc33fe8ec01a8e1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
