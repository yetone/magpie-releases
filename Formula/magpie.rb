class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6170/magpie-cli-darwin-arm64"
      sha256 "5b9ba44983f7d25458a91670b9d619e029e3a36250ee6c53526d3772d2be474f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6170/magpie-cli-darwin-amd64"
      sha256 "fee84eda24f359b178bea60de6d5646b7aa55579da85c393a1e70c78bdf34076"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6170/magpie-cli-linux-arm64"
      sha256 "5a203cb83334938a38d2bbd05a1d76ce562204a152f61bdf797a254b66ac11e6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6170/magpie-cli-linux-amd64"
      sha256 "93738d3442115a071cf6cd1b79c02e66874286e8a03fb3d9cd2bb9739e9d60b2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
