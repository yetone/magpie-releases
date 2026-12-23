class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7233/magpie-cli-darwin-arm64"
      sha256 "b41ce6f2d3175a493fd2e514963af985872126cef43a169b38650d5952176337"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7233/magpie-cli-darwin-amd64"
      sha256 "8788a5b1a2bc6fdd5f09b4f37b34bcb30cdbfb47c1fd4ca7e17af5087bb4810b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7233/magpie-cli-linux-arm64"
      sha256 "f4f76a4c119015d6ea6d3a350df1bfb54628913feb7e84a564ae86caa314611d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7233/magpie-cli-linux-amd64"
      sha256 "acec617f9b28db8c6ba2a568302374aacb4d5945ac2161607942fdc0cf60f218"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
