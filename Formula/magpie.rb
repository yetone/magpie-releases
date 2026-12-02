class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5390/magpie-cli-darwin-arm64"
      sha256 "7778385d427ff84f4ce8d742177f9554489941fd8107d03901ee005249d90a94"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5390/magpie-cli-darwin-amd64"
      sha256 "b6fae96c66f644d3cfcefc7a7f5537814bb965dcfb5adc58e80e1d4bc5c9a829"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5390/magpie-cli-linux-arm64"
      sha256 "b3ae08375c0e6bd3a91bb5c57a225d2c0132973d932ebf219f670123c2a36493"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5390/magpie-cli-linux-amd64"
      sha256 "b5b1aead76ca15adeafeedfdfbde540c89921417f6607586efb6ab59680d3882"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
