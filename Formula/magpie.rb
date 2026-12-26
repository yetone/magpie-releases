class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7738/magpie-cli-darwin-arm64"
      sha256 "34c6abcd33b45914be5d53aa50a930b5e4927e15a828e19e2d7db81416cdbbd9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7738/magpie-cli-darwin-amd64"
      sha256 "695995a0bd5f7471bbadae323bdfd0ea06487cbaa87957110e240fc98180cc5d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7738/magpie-cli-linux-arm64"
      sha256 "3be3e991bd701bec8c5269de4588c867d2816d80588220fbb33c68f602dd7da6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7738/magpie-cli-linux-amd64"
      sha256 "8de35ba7adacc07e37fcbb3eb28de803a4f69574bf61152097b10f4ac0b0ccb4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
