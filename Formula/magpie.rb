class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6935/magpie-cli-darwin-arm64"
      sha256 "1ec2daee6066a536bfdbf89fd8432fe49058c666dca980bfd85de9c2e30acf6b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6935/magpie-cli-darwin-amd64"
      sha256 "f544977219fa1ba64d35e5b4a9a33a3527eb0765de6b4076bbc4f4854d60ba99"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6935/magpie-cli-linux-arm64"
      sha256 "cf13c46030a7271b0b9b6ab1f80f376fff677c2b2541d4fbec890dc4010e34d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6935/magpie-cli-linux-amd64"
      sha256 "0ca5323580a14672af01b88c27467c258cc1c7757205a04b9fa7fd5040490ea8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
