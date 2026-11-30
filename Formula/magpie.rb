class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5188/magpie-cli-darwin-arm64"
      sha256 "ca4982fcf9cb3c1bd9e3fce5456d2925b02819c2b70e5da49aa37bd57deb1051"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5188/magpie-cli-darwin-amd64"
      sha256 "0d81f1d54b71b1c745d7ad9aa7de74decb1dcca8636aa549102c86357f1c850b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5188/magpie-cli-linux-arm64"
      sha256 "e739fd8f6b5355de498eb275413d74c85556da841e662b646fabb07d3191f4e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5188/magpie-cli-linux-amd64"
      sha256 "4476732382328c4a67fec4910d487f3168741ac12d4d37279fd0854854c1657e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
