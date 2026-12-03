class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5560/magpie-cli-darwin-arm64"
      sha256 "e01c56723db4ac995c971294e0ab830ed93f91c21f841d452dbf16f79fc065e9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5560/magpie-cli-darwin-amd64"
      sha256 "117fcb23250f86f0e4f6f5674e17a2f43540a605fe08c2db955df3c3acc56872"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5560/magpie-cli-linux-arm64"
      sha256 "aa5147f6bff278c24d1c3211005553a85b108152683e8c948777b5d8af031193"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5560/magpie-cli-linux-amd64"
      sha256 "125ffb8bdc33ec75baceedd240d5e82dd6d2afc387b89558be193562772d825e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
