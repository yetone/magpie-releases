class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5259/magpie-cli-darwin-arm64"
      sha256 "a7fb17d7dcb7da67d2327f086e692d45096e96d2cc022855a0a099e814006a23"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5259/magpie-cli-darwin-amd64"
      sha256 "594902f9a63f0d5d3241235f8e19e5593aed90f2d2496827658d82c01d822203"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5259/magpie-cli-linux-arm64"
      sha256 "4c92f505c9e5e0ca8912f52fe15a9e3662a3bb2865ef740b502b2b03b774eed5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5259/magpie-cli-linux-amd64"
      sha256 "a17291ff229118984cba8fdec3704defab6017c61f30105d93eae13d6003ea6b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
