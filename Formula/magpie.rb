class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5373/magpie-cli-darwin-arm64"
      sha256 "64647cc1a77c9a4332a91971fa3358e16edc641e10bfcddbc7f2b74a020e6005"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5373/magpie-cli-darwin-amd64"
      sha256 "e724c7be1c3335ae532d655e577946d9a0a48a53e37b6bd8920ca7eaab73b3e7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5373/magpie-cli-linux-arm64"
      sha256 "e554effd061ed70204c21d81330486686348d193de897c27bfd40d16b9b6013f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5373/magpie-cli-linux-amd64"
      sha256 "015c0cc3ed37987774e9dfef62f6baf86d8772b521d4c3e2412ce18b6191ec2a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
