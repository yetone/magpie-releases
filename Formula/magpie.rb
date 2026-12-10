class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6091/magpie-cli-darwin-arm64"
      sha256 "67db5d85fd79f7c6811b8e8fa68213a94140d92aa9950c05e78cbff51b41c1de"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6091/magpie-cli-darwin-amd64"
      sha256 "15efb6db3d55ddb6aff3a781e80c5568f0b0a59781ecf491546bb5c821e3d785"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6091/magpie-cli-linux-arm64"
      sha256 "05c94254869d637bc1fac406be7df58c7e2acb4d1110ab56ed33598accc3e017"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6091/magpie-cli-linux-amd64"
      sha256 "81ef2d999610cf07b4fb053464de20b6666cb379e2177e331f39a539c0285fd7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
