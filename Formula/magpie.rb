class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8274/magpie-cli-darwin-arm64"
      sha256 "e91c37fdd0e47df76af779813d363c83969d7fa06e6dcdc0a634ecb810b9a0c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8274/magpie-cli-darwin-amd64"
      sha256 "bb3c35a7e983c95f365ef4e303515781275a197b1075a502a4d0a012a0eb06ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8274/magpie-cli-linux-arm64"
      sha256 "5d624b4425724b97c856c3d01f21e2a3b3d21122b5fff45aafeac7630c00413e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8274/magpie-cli-linux-amd64"
      sha256 "d1b55300a545c1f9862f2b562b9a78845c7be15dc5939b3517a9d4aeeb4b31a7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
