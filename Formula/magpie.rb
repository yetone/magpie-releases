class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5686/magpie-cli-darwin-arm64"
      sha256 "3dce3fecf24ebc34b118ae72e1da5e3315fe35086a7bf20df509a0cf0ad4d402"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5686/magpie-cli-darwin-amd64"
      sha256 "486c9d41523aace612453613ed8ff1f3682df5a7ee088ca4a2cd48eafa52c79a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5686/magpie-cli-linux-arm64"
      sha256 "7e0436c7507fabf00290b07b709c9637b1135c0ab759a925088647bf2870d311"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5686/magpie-cli-linux-amd64"
      sha256 "05f34fa0f09eb9a0a6c4bdf3eb64e9b32b3cea9222fc8f9f299c5de95db6d8c2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
