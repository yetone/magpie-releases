class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7024/magpie-cli-darwin-arm64"
      sha256 "90a327a631335abab7d25dae3bbb3c2d67c62389f4641ca7091046064dc6d118"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7024/magpie-cli-darwin-amd64"
      sha256 "9560a534737d4e1cd795769af9cf40ecd6d389407603a82c928aa7d3e576c690"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7024/magpie-cli-linux-arm64"
      sha256 "0e312d4e977c6869e4e1708c3d4df60a4e2de49fb1941a116b97750693c51a7a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7024/magpie-cli-linux-amd64"
      sha256 "57bd0eb6b81576eb2ca7d66340c18264bb863276426ea9b21b65958756e20be4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
