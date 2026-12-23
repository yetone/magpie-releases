class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7215/magpie-cli-darwin-arm64"
      sha256 "4e54f0a29db6110bf6ba891b1fd4ad42ca9afc6f51ab29591fd07581080f2f99"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7215/magpie-cli-darwin-amd64"
      sha256 "da15d3981329a313cb381228ab7d84c716e51a5dd43b3f385a981939e51a88b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7215/magpie-cli-linux-arm64"
      sha256 "e7b191d2f8fcc7242b2ba853518bf14e65a91ca8540fc07f78b49ab2e0e90282"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7215/magpie-cli-linux-amd64"
      sha256 "06ef4268d53fff94e47554fe16edcd8feab2d737ff537d2e4623c273f2094568"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
