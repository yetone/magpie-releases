class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5821/magpie-cli-darwin-arm64"
      sha256 "8e98feb8e6d77e72d7369f71879710221343d75ed765747f0ebcd3ec1532d341"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5821/magpie-cli-darwin-amd64"
      sha256 "a83f69ea3250c58f616a8a36b03595ef992cf361bedd53ca45e05d713cc2d38a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5821/magpie-cli-linux-arm64"
      sha256 "cedbc2497ff70dbf51750e1b9d2b9a1aaeb69de80f02c31c14927543d2771ce9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5821/magpie-cli-linux-amd64"
      sha256 "ac749c6c57afb0c23fd73b988bb34fb7cbbadf446d24bb88898ad166ab183f34"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
