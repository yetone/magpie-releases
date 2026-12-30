class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8055/magpie-cli-darwin-arm64"
      sha256 "16331a05486717e7b56b0d8abfd13bdca2fc75d48c3352c42c5f3bceb86c093a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8055/magpie-cli-darwin-amd64"
      sha256 "676098b4516f819f2c3e45df3297e020015395760f06b3b39c5ce9011225c355"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8055/magpie-cli-linux-arm64"
      sha256 "17318a465ab3c8b4a38977426bb63a77e326578d83e93de5f049f85cff373b88"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8055/magpie-cli-linux-amd64"
      sha256 "13095f4c11beebfedb4209036d1b04c7a7e9648e80cfb0e4b6c0f8a3f5a82c32"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
