class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7135/magpie-cli-darwin-arm64"
      sha256 "e116de27cbd8fc993e9aa2e391eecffda259113f8adaa2f8205ca507e34cb571"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7135/magpie-cli-darwin-amd64"
      sha256 "496d73b31d7b7953204f53f173393ec04d940f3b2470fae07c70e8154f517616"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7135/magpie-cli-linux-arm64"
      sha256 "43f1922b831916fbb077b84ccafb03409e0976938ad696cacc5a402e421a0373"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7135/magpie-cli-linux-amd64"
      sha256 "99035f7a91f84427b9419af763a2743f6464c17f8414fabf6a05a730ab8904e0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
