class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7053/magpie-cli-darwin-arm64"
      sha256 "b1a42b74d4b8b742488909e686b4e75386b2037b6d3892e7171d704a37f09037"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7053/magpie-cli-darwin-amd64"
      sha256 "9e6350eb4470bbfc84c92586661dfd3fbc7b53a6db1ece423e5ea928b95316d2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7053/magpie-cli-linux-arm64"
      sha256 "64816c6d8d640e5b8933476a64c4f005934a2953df824dbcbbdc4848935b386f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7053/magpie-cli-linux-amd64"
      sha256 "f1c31929271b29e1e493574d14d87c8e66624677d4e4772e1c15c48622b1682a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
