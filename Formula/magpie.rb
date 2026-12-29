class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8004/magpie-cli-darwin-arm64"
      sha256 "7dd566f8d23d213cebd9a1b1a7b21a194f6f6ffc67c9bb126ce940d1a7ef36e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8004/magpie-cli-darwin-amd64"
      sha256 "822befec945719892bc78b8301de2f4a62cdc634b2627ce67ffe6e4c43e17b32"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8004/magpie-cli-linux-arm64"
      sha256 "da212cb447b5f5fbda91a2d953e68aaf88ed996175afaec7a173029fe1b78a29"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8004/magpie-cli-linux-amd64"
      sha256 "b131db0afa0770465d72533b93dae906459a91f03f880fb4b5f0d34daa1efa69"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
