class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7997/magpie-cli-darwin-arm64"
      sha256 "fddd547e51f8c7eeaa658948728c8dafc632b7afd0014c7e58a24ebc48fc6075"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7997/magpie-cli-darwin-amd64"
      sha256 "1184de79ec17110af0b7838d75fd72aef742231c7ec9994de6739502ffc60363"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7997/magpie-cli-linux-arm64"
      sha256 "e0a92dcfd1be4f4c92cd0c2b1f1924c194705d4c9d14fbeca563b06f8ca51e9c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7997/magpie-cli-linux-amd64"
      sha256 "7739061c5e306bc001c8acb93f727ea6ccce288a49fd1f3dfc2f38b578fbdc7b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
