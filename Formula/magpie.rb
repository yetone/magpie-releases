class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5316/magpie-cli-darwin-arm64"
      sha256 "b481756153c83a0255d0b8edd7773f08a86af3d56ab5f3d47d549959ac328f2f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5316/magpie-cli-darwin-amd64"
      sha256 "f6d47bd114cbdff010becb5565d7e4c12fa82c9b7d3894b3f6bce1a2b1a7bec8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5316/magpie-cli-linux-arm64"
      sha256 "e1517d71cb3f8e34b1c16581d44c8587f93788e9a82982e63af2b2b5df2e3f58"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5316/magpie-cli-linux-amd64"
      sha256 "789665f3ea4b8322853e4f2d8835bbd079346d0147fa4a2c018f414d686c2451"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
