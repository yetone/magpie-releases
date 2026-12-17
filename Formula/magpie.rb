class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6642/magpie-cli-darwin-arm64"
      sha256 "5110a047ae638cc6304bcce4b277caa8e676f042d3635718223a0b6aa2220b48"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6642/magpie-cli-darwin-amd64"
      sha256 "12759722a3b14119e147850fe0c4d23340fd26375b71367cf6c2dcb17f6434c6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6642/magpie-cli-linux-arm64"
      sha256 "8e4ebb4c49b40d3adb1a54b7cdafb0a050fa0d36831c2b44c3e5fc4270e1157e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6642/magpie-cli-linux-amd64"
      sha256 "fa71d77f790dc16d5b689b268fc3b167de7c472829d6cd50474117091948f582"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
