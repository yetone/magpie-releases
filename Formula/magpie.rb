class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7276/magpie-cli-darwin-arm64"
      sha256 "3e016248ed1904905f58e283665c7864b94c71eb33cf24d3f0b4c03fec978ed7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7276/magpie-cli-darwin-amd64"
      sha256 "7b9dfb9c8558593064167b6826ce8a1228d59a140271903212b16afcb0d221b8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7276/magpie-cli-linux-arm64"
      sha256 "e93cf2ab812d9dd4c081c4c5c8560fb8cd1b023f8f9b7578bdcce4e0f8898e11"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7276/magpie-cli-linux-amd64"
      sha256 "c2e56106fd8d1717679a130afed6b2531e687e99f119cd1ba34713e3f291cf12"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
