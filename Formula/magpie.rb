class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6031/magpie-cli-darwin-arm64"
      sha256 "3fea5692eb71069bd2f1d2f84e130775b051c1c93957a369c2569a335895167e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6031/magpie-cli-darwin-amd64"
      sha256 "2014352b819839b99d58bcdf452bf496480a2c564b8a0a359c48a85a55964d46"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6031/magpie-cli-linux-arm64"
      sha256 "7678b6a027ca46d745999120cb77045a656f56b3963bd57ebd17df9abbfaaa9c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6031/magpie-cli-linux-amd64"
      sha256 "755a4ddf8bcf90a5d626ef1fc52109b24e284d828a48e77411f9f4f67f755dec"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
