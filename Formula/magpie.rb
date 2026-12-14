class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6437/magpie-cli-darwin-arm64"
      sha256 "a1f1af902936af589adc51f6c8d3eb9fa26fca676b616d94be5e702ee9c49f3f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6437/magpie-cli-darwin-amd64"
      sha256 "8d30ae9e7edabfa9ed5f051c65b9210a7309906c718c26740fbf23a5f98d00f6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6437/magpie-cli-linux-arm64"
      sha256 "3553d5e9200d2499ff75e97d31e60dac9511d24f2ef108bb39dd656e7f40d0d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6437/magpie-cli-linux-amd64"
      sha256 "be5853362c7f31d9a9356db30b2bb486e3d7a2ea35e8a9ab1ddfdc777fb785eb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
