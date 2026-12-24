class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7381/magpie-cli-darwin-arm64"
      sha256 "df35f04f0b20f4a0dbd8b3ad3b3224d81749202209764b465b4a517c03db75f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7381/magpie-cli-darwin-amd64"
      sha256 "3bc00ad362df0745db26d617a9556257f67b7c9a3c2c23fd91a82c1ce1ae07e5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7381/magpie-cli-linux-arm64"
      sha256 "034eda1559fdead0af8103518e39b665ce850b5455f70e7538ba9e85a68a447c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7381/magpie-cli-linux-amd64"
      sha256 "488eb9bab6855758bb0a8834171910da8e21afa8bd240b9718acc035f9baf789"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
