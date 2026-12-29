class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7945/magpie-cli-darwin-arm64"
      sha256 "79ebd05ff9cab27a7f589bdb23069e141791c4f60fc2bdf9c18e4d7e173b6185"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7945/magpie-cli-darwin-amd64"
      sha256 "c2ed42e0ac224dc2f9400601383ce896e9c1dda9ccbf0cb0f91355300d69b005"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7945/magpie-cli-linux-arm64"
      sha256 "32294ba240ef2865fcbcd8b448d45dd87bfbd5b2a9b3aca4abf5458c93c5b1ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7945/magpie-cli-linux-amd64"
      sha256 "36073645adc70fb26bf3eca4ddcf51fd29efb6ddb381dac0557206f381ba52fc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
