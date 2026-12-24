class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7416/magpie-cli-darwin-arm64"
      sha256 "79237f082cd391739e04e4bb1c89816ddb47be95a97e183848505256fc643e3d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7416/magpie-cli-darwin-amd64"
      sha256 "b6229d71ee74301bf10ad6d20092d2a3f5f703e4bfa34ef26175b9cb7e7ee191"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7416/magpie-cli-linux-arm64"
      sha256 "dd4d262eacc056d42a81f3f13eb231a91331afed74305ae1604dd367b4dc87d6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7416/magpie-cli-linux-amd64"
      sha256 "2187691662544ab64cced49f4d07d3750b36552064b8f27def4c3cef2f3d81c0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
