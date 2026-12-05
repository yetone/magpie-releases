class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5730/magpie-cli-darwin-arm64"
      sha256 "7cfb178d8e3717392a3528c1fc851f822d1bf517fc2b03a3777524c341822209"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5730/magpie-cli-darwin-amd64"
      sha256 "ddf25f3152a31faad86b020a245651abbe9fb5a70f821e18f16e8354e0f6e77d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5730/magpie-cli-linux-arm64"
      sha256 "20bc6cf2d0b1acef28730dab87051856d329dfc91401defd18025dc7ac7fc85a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5730/magpie-cli-linux-amd64"
      sha256 "ac1e4d0e5005422b84127ae115ab972aa8c0cec1a87d27269ace7d056a8280c5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
