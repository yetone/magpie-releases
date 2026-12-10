class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6079/magpie-cli-darwin-arm64"
      sha256 "8615abe07837d2c1344f334b1cb3ac4600fccd93977540c8600978c674dd8d61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6079/magpie-cli-darwin-amd64"
      sha256 "e3be90c2a684741a5a250e8bfdb8357289271d0dfbe26b80f1a228b577d89945"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6079/magpie-cli-linux-arm64"
      sha256 "cfebac46fec2f21b90302c35d5375cdb73013f2ce105ba4d35457ab985ec20ca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6079/magpie-cli-linux-amd64"
      sha256 "7de4e4a46246770cc36248f4d643dfd1afad2a9ec519f2acdb9748ec455fc43c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
