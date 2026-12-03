class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5512/magpie-cli-darwin-arm64"
      sha256 "5f214123b02ace57809be956032a7df83d7c0d2388d7cbf2b4a5b63a71c8d978"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5512/magpie-cli-darwin-amd64"
      sha256 "1f821a13e58916b35823b23f547a6fc54bd92198b1e8901c21498f439718d1fb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5512/magpie-cli-linux-arm64"
      sha256 "6ac31d1f686e91484aba85078e4e636aedcf1b224ac09b3ecc3db05315b55fe1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5512/magpie-cli-linux-amd64"
      sha256 "1880a23280a113bbc91fc8b458bb2bb7198969836c28edd4f9bf97eb596f5662"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
