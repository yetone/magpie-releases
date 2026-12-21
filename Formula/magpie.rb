class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7012/magpie-cli-darwin-arm64"
      sha256 "e25b2ebe51fc53ac02f453bbf3dadd2ca79b6d9c00b8fd95230795473a3959b3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7012/magpie-cli-darwin-amd64"
      sha256 "7bc1aae53fe4fc9124c47dafc896cbceae867affc0a050e76076422dc2ba2717"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7012/magpie-cli-linux-arm64"
      sha256 "5be990288ab690ccc232fdd13f419109564e06e59649361841cddd4105bbf0cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7012/magpie-cli-linux-amd64"
      sha256 "eb2c5f235ecbeb8971d516cd36e5d25934a2b8563731b0389751c0ae4c323f25"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
