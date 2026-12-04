class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5632/magpie-cli-darwin-arm64"
      sha256 "5daa927ce7b505e8f60cc2a23d23c0abdd33b6f55c410b266c10d061db0cedd1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5632/magpie-cli-darwin-amd64"
      sha256 "a3f2f121707326ca69552aa9f28cf00c47753a373e61d103433a5e5ed46ead55"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5632/magpie-cli-linux-arm64"
      sha256 "26401cea7182a95bf54987fbdec7d8e87e86c3a997660477ab0897f809fca493"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5632/magpie-cli-linux-amd64"
      sha256 "89ac621403e32c5f9055fbf0582bbba929cae9cabd35f7db3151c217f4075fde"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
