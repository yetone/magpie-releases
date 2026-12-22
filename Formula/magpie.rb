class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7078/magpie-cli-darwin-arm64"
      sha256 "1ba6b8133d51879f8c7a47214f9cedfe98e6061913bfc058244eac1f1606c249"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7078/magpie-cli-darwin-amd64"
      sha256 "4566e644bea6dce85f13d248c7260caf7f7ee3253c1fd9af3d579f71555a54ff"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7078/magpie-cli-linux-arm64"
      sha256 "883fac0d7173044c56d1b13d3df93f25cf611198f269797a227501f7ba3bcd85"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7078/magpie-cli-linux-amd64"
      sha256 "65988b093c7be773b01ae6c950bf157fb4ca50f2ecafbbadc17f6ee39b78cfbc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
