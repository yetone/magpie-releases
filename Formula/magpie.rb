class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5454/magpie-cli-darwin-arm64"
      sha256 "98833a16ffd610309d28afbb6b0d5e577b49532aaef771691cce8a70ad79e840"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5454/magpie-cli-darwin-amd64"
      sha256 "31351ad0e1123b744f68a0742c6bc2ebe62000bef8df9539189892ad4f4295ba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5454/magpie-cli-linux-arm64"
      sha256 "eb3b2046dd76ab45873a5234af24099c14f0d853b34dcd53673728c980e247a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5454/magpie-cli-linux-amd64"
      sha256 "017442bf6d906b72df7967e4062a3cc9dfffd1ae17847dfbadb915e4778d0dc2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
