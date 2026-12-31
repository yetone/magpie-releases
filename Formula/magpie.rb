class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8122/magpie-cli-darwin-arm64"
      sha256 "51422910b05431d05343935527466b532f05c08ba0be215d6da624767c2d2caf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8122/magpie-cli-darwin-amd64"
      sha256 "b73be7a89b029e4a3dc272066a6f73747cb1ed8cd57625932182383709f08241"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8122/magpie-cli-linux-arm64"
      sha256 "55979875377cd1b33197134778ad1434fa70042b50ac17265dddf821f992128c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8122/magpie-cli-linux-amd64"
      sha256 "cde8fc3e1b6f00dbbb0c3a7530aa353a4fcef67a765b4f2f5ada503261f1abea"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
