class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7708/magpie-cli-darwin-arm64"
      sha256 "901f198ba7115e55d23df7d2ea455888299d6c44695c526be7891b704236a738"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7708/magpie-cli-darwin-amd64"
      sha256 "3777cb778f11b6dc55dc8f9d8561bd9084c3a7a5e37299b424dcd38e5ddcc0cf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7708/magpie-cli-linux-arm64"
      sha256 "0bfa809308e20d89b90264cdd64bb924a8ef30a12144fbac52ab63d0bea0ab2a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7708/magpie-cli-linux-amd64"
      sha256 "427ba0fc8d5d3a66dd1b436cd399e6e0fb721cef8a5ad1019238d741397895a6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
