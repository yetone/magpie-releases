class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5337/magpie-cli-darwin-arm64"
      sha256 "25f0fc658f75025a60a9221752ce0a1ded2a8506bdcd4b13f105fd6c04f4df81"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5337/magpie-cli-darwin-amd64"
      sha256 "e9883457ad3cda76e9f25f5cc458dd34e6774b58b169c9ee583d9efbfe8d56ce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5337/magpie-cli-linux-arm64"
      sha256 "0ddcc3309d5f3b4ca69cff553c890b54c9e2113e677f6e3bea1cd9c873be4151"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5337/magpie-cli-linux-amd64"
      sha256 "3bd33191266600c6697d6d7d046b2be43ec8331fb8de6df8c65de1946ce68afa"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
