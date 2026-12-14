class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6448/magpie-cli-darwin-arm64"
      sha256 "fbb1d93fd0b66d336c8470a2d24a99ec088bff9440b9bab355226cde07295843"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6448/magpie-cli-darwin-amd64"
      sha256 "62fbf11610295361bbf2651bfb133d289037acdeb7943f38a89379fe2596ecc1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6448/magpie-cli-linux-arm64"
      sha256 "dd2e13a85b8c52f524d257f6f03822bf80f6c8a701bf36aa9d8ff406088480a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6448/magpie-cli-linux-amd64"
      sha256 "28687106fc8ba792e980615972cb561415700b144f712884df5f06ebdf164c3e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
