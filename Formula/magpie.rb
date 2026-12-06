class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5812/magpie-cli-darwin-arm64"
      sha256 "305376985cc915b2b30aad216dbb1b660668d08d33d7acc8cb619c9369ef9474"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5812/magpie-cli-darwin-amd64"
      sha256 "abe3128482c5dc262f8375faba0499cdfcd82b77935afa3921845fea5e611a32"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5812/magpie-cli-linux-arm64"
      sha256 "cf359698f3ef8548dff5b4181cd9898212b4382e5fa36e701438a7629c416688"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5812/magpie-cli-linux-amd64"
      sha256 "1ab08a4d851f4bc8d1622f8226a89d38b6251d938e9520997cd9947002cdc6de"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
