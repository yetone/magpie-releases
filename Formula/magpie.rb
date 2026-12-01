class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5256/magpie-cli-darwin-arm64"
      sha256 "b5ef349c41610817d57b8e9385480da7fc0a38cec7a72eb8d43da535a305290c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5256/magpie-cli-darwin-amd64"
      sha256 "30f301241253d031cb78de77c23faac9bee9c441e2192a30601d86f32ecbcd01"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5256/magpie-cli-linux-arm64"
      sha256 "de981a9728dd007e59d81e3681eb60b7ba35e46f0672349b372f3e8968cf492a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5256/magpie-cli-linux-amd64"
      sha256 "42784478cdd42417cff8491bc4d553f8f0139760b7ed47f49cef5026cfebecbe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
