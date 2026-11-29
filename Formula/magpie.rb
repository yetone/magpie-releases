class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5121/magpie-cli-darwin-arm64"
      sha256 "6cd1b57f879903ae4ae8e5d97b123561e237360bd7a245b1e5e4b8fbf2f14784"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5121/magpie-cli-darwin-amd64"
      sha256 "444fd9dfda229f8312c7c38110372d7794a04521a7183384de20bbee6910ca1c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5121/magpie-cli-linux-arm64"
      sha256 "28630b83ff3cae204977d9919ba37d54f11e2932c49908b7dd16da827cd33a63"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5121/magpie-cli-linux-amd64"
      sha256 "ff390c7b37747715af684793fb32881b3e84a94b80ed8c960d59a68f5045e1e3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
