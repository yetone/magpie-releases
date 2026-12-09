class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5984/magpie-cli-darwin-arm64"
      sha256 "ae5c30d77123eef44263b5a007bbfbcca7523e867d4219abab3e122241a97fe1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5984/magpie-cli-darwin-amd64"
      sha256 "157ffd06789945c4a920177fb5805a89baad1745363e1866e53b24c415918563"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5984/magpie-cli-linux-arm64"
      sha256 "34ec6446994f175e663215da908f4fd4bc5b0624281e817f3ab4daa42ce80f21"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5984/magpie-cli-linux-amd64"
      sha256 "64b1c09a8a7ee15e8c222ea7c0e3b8504da4a02b8a6bbc752c5e70d157384352"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
