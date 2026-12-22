class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7046/magpie-cli-darwin-arm64"
      sha256 "4f13fe56ba02d161cd1749cd79812bee284252129e8e05e2bf84303c7e76cbd6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7046/magpie-cli-darwin-amd64"
      sha256 "0c11ebea50ac07f35e305216ca51520910dcb8bdcd4a05730bf464c224bb2c01"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7046/magpie-cli-linux-arm64"
      sha256 "5fc8aa9c67ec2fb85aac7566726edbeb882bf3fa64c33d2d988775ffec9b7ee5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7046/magpie-cli-linux-amd64"
      sha256 "f6cfd7893b428fda49a436b27ab8b6a3b9dd9f4be57f9d1ca63a92232f6b1c6f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
