class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5690/magpie-cli-darwin-arm64"
      sha256 "5d97eaabaa51f6b291b8da9f4811b57b12ea5d0e7ec3d7402993c9f959fcc558"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5690/magpie-cli-darwin-amd64"
      sha256 "a244149f655acabea99c35607422df51dd2dae37ade3107e8880384676d7faba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5690/magpie-cli-linux-arm64"
      sha256 "d642273a687ada270353450c40b1b4fd618768d195528ec319ff00b0ad3995c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5690/magpie-cli-linux-amd64"
      sha256 "8acaea30167a236da4aa54741b9bd41f43c7eeabe4f15f6159e183752787dd94"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
