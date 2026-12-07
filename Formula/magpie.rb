class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5894/magpie-cli-darwin-arm64"
      sha256 "df4396a75dc8413e20be4b6f211b771defc30b3359b4af3b2df4ee78c29de480"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5894/magpie-cli-darwin-amd64"
      sha256 "ae315b5846337c23536ab0493744621c29ef28744a9157875594de58a7f9fac7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5894/magpie-cli-linux-arm64"
      sha256 "b096471a55271ac95cba8a0aa01ec778ffb83d573bcd4455830c74c149f8a964"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5894/magpie-cli-linux-amd64"
      sha256 "8fea753b2fdb96fcaf14e40ddf44e504af497109459e2dcaedc24586fb9446de"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
