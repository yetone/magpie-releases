class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5782/magpie-cli-darwin-arm64"
      sha256 "36af2f47b72da4e1eca1d75fd2035034dcc3ddacd1a02c1fd77b624ec3483923"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5782/magpie-cli-darwin-amd64"
      sha256 "1c15f150cfe1a43987f2e332aa160f4dcdeb24951da767cf398ea9436478541c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5782/magpie-cli-linux-arm64"
      sha256 "e6a151757891c4caf3febc1bc21c6705b873e699f54bd9caa7e675e36171d8f6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5782/magpie-cli-linux-amd64"
      sha256 "f98eed6d655c78db32c3bd0f3553d54e3cff2b952b98c1f14358df3b07c7f8a3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
