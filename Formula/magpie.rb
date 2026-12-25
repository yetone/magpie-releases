class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7601/magpie-cli-darwin-arm64"
      sha256 "14fffdb1fdb4b6e2cc2094c029851ff4a3f08e3d29e237fd2fcf88587918384e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7601/magpie-cli-darwin-amd64"
      sha256 "046d706adf85717d8427b7c57d7f5301565d1b46853c0ba310613f374878c9e5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7601/magpie-cli-linux-arm64"
      sha256 "0216487659817fbb335127978a91035845345c1cf766fa32c5f2ff5ba0bbe9de"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7601/magpie-cli-linux-amd64"
      sha256 "34d99117f642c308081afbc8a134f2ec70a8700642283ae75901e89f90af6a1b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
