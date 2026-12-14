class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6443/magpie-cli-darwin-arm64"
      sha256 "f4ca400f2e202ae91304c79cf23b207c85d14f75dcb348352574a970af21d14e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6443/magpie-cli-darwin-amd64"
      sha256 "af0dc52dab1de2a2c233ee38a9dc65ce88d90effce83057af592344d59c9e711"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6443/magpie-cli-linux-arm64"
      sha256 "2f6a954f7f84d3ca4de7ecbfdc89c45ea9769605ceb106098dcb629b21867e35"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6443/magpie-cli-linux-amd64"
      sha256 "50be686f02b19971c4e2e57d7f809f4b48eb6e9f4560338cfed72f3d7dbf444b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
