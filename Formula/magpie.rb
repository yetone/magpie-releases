class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7180/magpie-cli-darwin-arm64"
      sha256 "21784539ec2f466d0a64e35320fcbb818b0ef24b02ae4acb8cd31ec8c5e9b785"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7180/magpie-cli-darwin-amd64"
      sha256 "770e82cba106f98f8df580c1cbafcffb5e749130e20352e344a6d61bae911b8c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7180/magpie-cli-linux-arm64"
      sha256 "25258b06d2faa9d6bcaa471e515f6815d359fea8b1a5c1b76ed4ec07f8898421"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7180/magpie-cli-linux-amd64"
      sha256 "a165cbb31209948646228c001ce9730679105e1b295498739d9379b76d1ba32a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
