class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6150/magpie-cli-darwin-arm64"
      sha256 "f55449462e8c5a4dfc8120fb143dc9cc591e24e8fd09ac8c7b18dbbf9aa4ffbc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6150/magpie-cli-darwin-amd64"
      sha256 "3761e87cce2b990a2a08f2bbbaaf4780345660508c68c032e99440b107e33bb3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6150/magpie-cli-linux-arm64"
      sha256 "23e943ee30ccb01560704d8d3a9de2439238df34a3d8e916b3d04498380661e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6150/magpie-cli-linux-amd64"
      sha256 "7931eef979526ce55d512e8c011d852c7a266b564fbc771bda2e879ea3405b3c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
