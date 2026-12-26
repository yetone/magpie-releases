class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7734/magpie-cli-darwin-arm64"
      sha256 "a5687bd82afe15cd93f5f3026dc0a16c253474e19e042284df2ca66f5d68f1ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7734/magpie-cli-darwin-amd64"
      sha256 "8972fb9868766289199b95666e2796c27114900061d4fd9957dd982502008575"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7734/magpie-cli-linux-arm64"
      sha256 "c680a1d895cdf788ebeca51185c286425bd30ac97045239356294bfcee2a1428"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7734/magpie-cli-linux-amd64"
      sha256 "70d23bad9c315508c015fdbab193a90ebd6cb8104e39ad69e26bb3d1e300882b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
