class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5793/magpie-cli-darwin-arm64"
      sha256 "f1d9751cb61d85eb8c8e1cd399714ad783bb231e6df1387537740856c139fc02"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5793/magpie-cli-darwin-amd64"
      sha256 "761c387f858ffe6eb233655255b2980242bece44f9f3a8ad242bd1c842bc196d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5793/magpie-cli-linux-arm64"
      sha256 "622b8d249f6295f12b4698cc63193dc9f9f72391bf46fd52a97ee2c09e4c2c35"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5793/magpie-cli-linux-amd64"
      sha256 "1ca8c0f88f11f33199576045b1954aa086314ab80ef517af279697e224e35b43"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
