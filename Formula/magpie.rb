class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7405/magpie-cli-darwin-arm64"
      sha256 "d236e1f538c60c226d3ec4e21fb51b48252b16c989578f9c4cd68ee7b4667bd9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7405/magpie-cli-darwin-amd64"
      sha256 "682cd308b7b9be6c5c8c4615e37eff121fa207eb7531c1ddca80c6dd2af40ab2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7405/magpie-cli-linux-arm64"
      sha256 "90fc3fd11e25efc29b68c533036450e08ac95f930d5960bbe91cf2586b8d535f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7405/magpie-cli-linux-amd64"
      sha256 "dc2cbf3517009150a606ddc07c2cf0f95f4e12bcb0d7ee0ee751b6ba5f430377"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
