class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8058/magpie-cli-darwin-arm64"
      sha256 "14847c4d9ce08181a8ce77e4433ca12e242958267334ecf48e911b33d5be1f72"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8058/magpie-cli-darwin-amd64"
      sha256 "018fe7220ea6c3a3f92f7a1ed15212dd0c281785863132841cef6ae301fff9a8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8058/magpie-cli-linux-arm64"
      sha256 "6f80cca335e670d0ec560dcbb513a95cdd1a86db038ce75ffad05da0f544a2d3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8058/magpie-cli-linux-amd64"
      sha256 "ba6818898bb54a6f46f02768782fa9a410a874093e2e14c02178fca2cd136c4d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
