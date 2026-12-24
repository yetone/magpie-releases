class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7375/magpie-cli-darwin-arm64"
      sha256 "209f7dc0a0b35a51856579fec66f520fbb4e2a77b639f88d8d59b5ea3817decb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7375/magpie-cli-darwin-amd64"
      sha256 "c397c7889147c72cb48238e5a2f61a9f04aaaede4b1f0fa87aa5973ab86c4511"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7375/magpie-cli-linux-arm64"
      sha256 "efc7ab7c19eed8fb1ff681b71010a41c5ab2efa04c45a9c32c058bb6edb54c9a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7375/magpie-cli-linux-amd64"
      sha256 "ceddf962f04113bf539d6de46ade8aae69e1dfb0e442bf9e7699971595289e47"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
