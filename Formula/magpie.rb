class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7511/magpie-cli-darwin-arm64"
      sha256 "9e5d697b1ad204ff5e003748e7ee8dcdff8e849df4f6eeeb4dd71307cde9d5e2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7511/magpie-cli-darwin-amd64"
      sha256 "a8a91f12665634324d8882f0f2fb64ac9a015f48795ae2a407e7057382636d6a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7511/magpie-cli-linux-arm64"
      sha256 "477603ac7add76d09ff7e8cab2f2c8dddac60047b359811319462c3dad474451"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7511/magpie-cli-linux-amd64"
      sha256 "e56bd2b8be121fd18cb43fef836d1e48a895abb3f1cd595963ba8cb2e00d6e63"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
