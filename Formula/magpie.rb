class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5182/magpie-cli-darwin-arm64"
      sha256 "2c96b1dca069d01ff4ac24d4d17795895c9467f4bb1178ddc7874345fcc0167f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5182/magpie-cli-darwin-amd64"
      sha256 "83d7b40f71a1a41270af3406cda0a5578c4b36006beb73d076b01e045e607b25"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5182/magpie-cli-linux-arm64"
      sha256 "46c406d6ca4b37857875b3005a7f3a8ab8aa6039f60baf1b0ae44b02763a5b03"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5182/magpie-cli-linux-amd64"
      sha256 "cf7611815ce185c6bc0d0fe3a18de2763441e7f8902cbfdddb7fde553e3bb357"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
