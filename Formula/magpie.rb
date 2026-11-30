class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5137/magpie-cli-darwin-arm64"
      sha256 "72183bfe5036205cf63a916ddaa01cdb67a6764d42a385d63a0cd00d0c7a7d57"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5137/magpie-cli-darwin-amd64"
      sha256 "37adabb00edba8800945112bb919a57aaed82bf4a61eb9d25240eeb4d15eaf4c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5137/magpie-cli-linux-arm64"
      sha256 "ec7cf03ca39fd412aa5302face5e020b5f8590d569e675915abc3238d87de8bd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5137/magpie-cli-linux-amd64"
      sha256 "117dc64a20230b3ee6a6dea4f4d8750798ae80cb4e32ddb25636deb1205cb63e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
