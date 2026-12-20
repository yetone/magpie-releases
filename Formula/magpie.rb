class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6882/magpie-cli-darwin-arm64"
      sha256 "35c10cfcf18e9a72e8bdcc3510d079871e325be321a0f97a4d232c4369823024"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6882/magpie-cli-darwin-amd64"
      sha256 "29881fbb7213732a25a74c2dd24e23f40ec64e8289dfe3b8e6ef421ac6f06fe3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6882/magpie-cli-linux-arm64"
      sha256 "f83acb6bdebc31fc5ed3230dd1fa4cbefeda5025ae78b6b65044ffb5d39fad3a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6882/magpie-cli-linux-amd64"
      sha256 "10c9ff61846d432c7ac89ee125d0b31c18a4fdbe6c49ad8cb507db7f5c2a5e49"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
