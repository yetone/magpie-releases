class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6836/magpie-cli-darwin-arm64"
      sha256 "04ec4f983d099c5075198c062bd42ab5d6eeb8e84008bb819970c69ca546f8cc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6836/magpie-cli-darwin-amd64"
      sha256 "11bebc61d301521aaf159ba502b819f79deb5c0e9992af43692dd7cc61ef97db"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6836/magpie-cli-linux-arm64"
      sha256 "ff6039b8e17dff7d77d74826cf806b658aa30a908c917f5ea785f133333f8435"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6836/magpie-cli-linux-amd64"
      sha256 "ff3f550b4367754768d4d4dd6b64cf448176629983ee747311a0197e76c79ad8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
