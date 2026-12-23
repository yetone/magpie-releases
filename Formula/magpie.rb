class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7216/magpie-cli-darwin-arm64"
      sha256 "198f7c093e47bbb6d770e90c18b6bd15cad241b2d88d272b0b1f2d25ebbe1de2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7216/magpie-cli-darwin-amd64"
      sha256 "988804380b8d8ded0ea11c7245158ae706757dfde309560a1c1160073295b334"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7216/magpie-cli-linux-arm64"
      sha256 "41492e87f5b023d06cb17d83c057a92a290ba81cefe25184e669593cef21d692"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7216/magpie-cli-linux-amd64"
      sha256 "0d8f58f94a22cdf9e75bf07507cfa394e8270f4ae6e5728bbb41eb382286705b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
