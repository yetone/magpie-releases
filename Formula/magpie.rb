class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6999/magpie-cli-darwin-arm64"
      sha256 "e37079891724f1b6d336ada8bf9acb2ac85534848ba6a8eb473bd388186b09c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6999/magpie-cli-darwin-amd64"
      sha256 "7812261bb86fb341fa9ec417911aabf99fbec3ccb22912f11c30e260933df1cc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6999/magpie-cli-linux-arm64"
      sha256 "2fa32ade1984a85d40fe3e4071559c3e807210b7780ed5b8a74c976e3ec62c67"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6999/magpie-cli-linux-amd64"
      sha256 "3ff3e6727ef9baf4a064a92fa84dd48b2758f37cbb08b3f4f8304866240fdeca"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
