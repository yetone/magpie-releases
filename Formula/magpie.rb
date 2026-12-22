class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7067/magpie-cli-darwin-arm64"
      sha256 "a44695c213bd54c5ea64327d04c2abf5beac2fb2674022bd9212891d25555ffe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7067/magpie-cli-darwin-amd64"
      sha256 "c59bf536c81fde7e4dc7c41540df1b49ef2dac83a311a1ff8642207ff3450ec7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7067/magpie-cli-linux-arm64"
      sha256 "babac520948099163e8891fa449806740adefa1397fe117cdfba8eb7801874ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7067/magpie-cli-linux-amd64"
      sha256 "c29e733a347cfa8a22caf835910fe773748a1f2f56aa4dd513cb02c75fe511be"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
