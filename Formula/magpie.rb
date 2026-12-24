class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7502/magpie-cli-darwin-arm64"
      sha256 "bdf0c3d2cb2a758748b00c40079b07890601af15350c3249fe798efadda8b7ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7502/magpie-cli-darwin-amd64"
      sha256 "a0a9212a26ef163f421df8c4b687ad9130af4c71ba4ceafa36abd40fdb2f9c0e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7502/magpie-cli-linux-arm64"
      sha256 "ed1227d8fd82de0ee85542e6322b93376b8e5ce02f8408b91f4816734c761ff2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7502/magpie-cli-linux-amd64"
      sha256 "df4d29ac9762a80c00ea9075d6592c64fa5e6bbf0ae79bca2dea8577bf1aac29"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
