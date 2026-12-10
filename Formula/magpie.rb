class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6062/magpie-cli-darwin-arm64"
      sha256 "d605a29d49a27ffaaed90f07c7bad03453e452b52e3cb227d3ed332f1485c9f7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6062/magpie-cli-darwin-amd64"
      sha256 "7e625661f2f6f7da115b269a50a38b936f0f044f31b0f8029887dfadc79979b3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6062/magpie-cli-linux-arm64"
      sha256 "ee5d540400b046a89081f1b41a8f1935d306f10c87c4d4669d10b03a82305f44"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6062/magpie-cli-linux-amd64"
      sha256 "3ff5496afc71f72d870547a070df2b31586d3f672a4cb8684bddff9f5b931a4d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
