class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7991/magpie-cli-darwin-arm64"
      sha256 "f17681fffa189deed2e3b3f224aaff5c28fa024de7fab1cb26ba0c29c87e21c3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7991/magpie-cli-darwin-amd64"
      sha256 "380da0979ebef838b51a2cf7b30e7abb59371c15bb38e25249a3e25d4f05a0b3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7991/magpie-cli-linux-arm64"
      sha256 "90c65ff3ee64b1d518f38c90d2ee5b81893cb22010ab426376cab74e06c2d554"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7991/magpie-cli-linux-amd64"
      sha256 "22dc633fdd82224768f61b4c7e7b154f9ebe95d3213cbf7f05a34fbecaf34076"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
