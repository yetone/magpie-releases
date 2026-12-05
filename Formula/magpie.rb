class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5729/magpie-cli-darwin-arm64"
      sha256 "25aa81cfea458793cefe1fd75e75036d83e4561b17e7534d89c4d71ec2bbbfcf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5729/magpie-cli-darwin-amd64"
      sha256 "098a490de7d3882dcf5f5332f738cdf802fab9477464a42f79841c5cfbabaebd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5729/magpie-cli-linux-arm64"
      sha256 "4d5a453b557ce7ddb0b6d3d8da25df0bc1318a1ca8ad525c1ed90aed162d250d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5729/magpie-cli-linux-amd64"
      sha256 "bab7a8b27c4e39766909679c1f2405831de4fd7761c8b2c07d92db2a3d21eb70"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
