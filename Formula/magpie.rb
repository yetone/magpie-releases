class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7940/magpie-cli-darwin-arm64"
      sha256 "e31a24464af48b9c2e4d96158de539a95dbe16b174d6db7b6cec6b693b7bab45"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7940/magpie-cli-darwin-amd64"
      sha256 "c72912cd68cb1e86e60734568838d0dc7777c5e66d3745c989f9bf80c699bba1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7940/magpie-cli-linux-arm64"
      sha256 "b6d4c69688438a73397a62b95f2597ffa3122da64ba75c914f32e30b195ad12c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7940/magpie-cli-linux-amd64"
      sha256 "c29a39a78f0d7085bdbd360fb81420fd3f917244bd062a05df8349d51ce9242d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
