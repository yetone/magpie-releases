class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6426/magpie-cli-darwin-arm64"
      sha256 "332587392e53477ce1b0c40badb134d6c35817e08f209093ece9da25597cf459"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6426/magpie-cli-darwin-amd64"
      sha256 "6e474745496c76da0a4a5124bba464e6c9d79c06f10db08efb3c3fff49f97fb9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6426/magpie-cli-linux-arm64"
      sha256 "766c2d294a4a77182af5d4342dd47b8251c9864366c3381ba575cf4bfe0586b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6426/magpie-cli-linux-amd64"
      sha256 "d510ed091e0dc143d30c001861212f3cf460a3e0be3b6bd995c2edfc023b7aee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
