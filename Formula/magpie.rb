class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7473/magpie-cli-darwin-arm64"
      sha256 "fd88193caff307d79654c22e76d5a42fc1d11e1e4b36c37b842e1d179fb938a6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7473/magpie-cli-darwin-amd64"
      sha256 "246f85ab1d01855262ea4275f7cbd4963ee650d3ff3e5dc1d6b73eaca544b583"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7473/magpie-cli-linux-arm64"
      sha256 "d9421fe64845fa7b66c5044e2cb03fb89919f181394abc5ccd21454add8db105"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7473/magpie-cli-linux-amd64"
      sha256 "d221823f7b92f25f32672a4557c33f7996e22707e7399c8e3f2cbea8883aec92"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
