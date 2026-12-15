class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6561/magpie-cli-darwin-arm64"
      sha256 "1316a6020098bb1ec989a8752a4136cc23f81079901dd33a4380fdaeee744069"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6561/magpie-cli-darwin-amd64"
      sha256 "ca272d1b8e574dcf51ca24925be99dc11c978b668b926cae3d9cc14ba1399f34"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6561/magpie-cli-linux-arm64"
      sha256 "46f0b03a0afb2f1f0293e76bce5c5867d33714b0c4e96f5e96c9b861825a7389"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6561/magpie-cli-linux-amd64"
      sha256 "4a1feec2329a892a156c85d777f6d72d0b215b48c07af46983887de289528110"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
