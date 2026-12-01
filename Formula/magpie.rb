class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5303/magpie-cli-darwin-arm64"
      sha256 "f35719b75f213cf969b8c447c54ac0af181de1de0677201e2309d740ab02c19d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5303/magpie-cli-darwin-amd64"
      sha256 "5b00b9b3ceb64028549c9130f562c2fd811992c6f7fd8ea3e4debeec2c13e6f5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5303/magpie-cli-linux-arm64"
      sha256 "b64ab52155b7e977e69ce440c6712c86c1a552d0f6bfd04c436c09f7a00e855b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5303/magpie-cli-linux-amd64"
      sha256 "07bb76966dad82c9318d70d8b3ab09a771277e0882857f2fc69905713bc7e22c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
