class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6467/magpie-cli-darwin-arm64"
      sha256 "022f5ce0b170f033bd60e648b3e9b67849b44aa4cef9b67b82ad01e907e8e87e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6467/magpie-cli-darwin-amd64"
      sha256 "2d0300b440c23c25d3becd7b365477ad128ccc6f970f2ed01fded7da08cecb48"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6467/magpie-cli-linux-arm64"
      sha256 "fc8cfc44259f0289aef3d8eaf9b92b0044db6c9c8670283f8542109fd7362978"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6467/magpie-cli-linux-amd64"
      sha256 "341e1b0c2aa06ecf6c5256bf69dc99875dcf3523b02ed902142f5692e04f43d4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
