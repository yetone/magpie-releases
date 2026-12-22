class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7077/magpie-cli-darwin-arm64"
      sha256 "3b54ac2761135717fd10d3e26fc072bc9f4569aad03b50be79fdb343ff351527"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7077/magpie-cli-darwin-amd64"
      sha256 "53a92bb588aa9e18d63038fc2a1c99afeeb432fdd791940588a4c54dac5599cf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7077/magpie-cli-linux-arm64"
      sha256 "45185baee9eaf08584e2b91e811fb010a293dfa7dda716fc42e2abe171edbb30"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7077/magpie-cli-linux-amd64"
      sha256 "651e07642c07fd8341ff4f46c901d9ffd020da723a3934db0fdcd5ff27a210b7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
