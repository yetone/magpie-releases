class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6573/magpie-cli-darwin-arm64"
      sha256 "14ee1f0fb5aaf634790e52877945a870dd7978f63eb8225af90187adc276dbad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6573/magpie-cli-darwin-amd64"
      sha256 "a7e793edae8912b5f353831d398e7277800830969798e527835db350df1e3f28"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6573/magpie-cli-linux-arm64"
      sha256 "c43a7a2ec2e08841c99500b4370772044653bf9359c8d5a1514fc729237901a9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6573/magpie-cli-linux-amd64"
      sha256 "5bcdc28e5ee7391fab1989ac82d42a3eef6a56b406c54d2147b892166b6d4108"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
