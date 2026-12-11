class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6161/magpie-cli-darwin-arm64"
      sha256 "91d77526390e3e902e1eaa8f11fef31c66c18ba6eba2a2af0d3e62f5ba5014ce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6161/magpie-cli-darwin-amd64"
      sha256 "0665fc3debb842fecf9c4474187b90c0d97e999b79cc58afca4b389c0acfe9c9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6161/magpie-cli-linux-arm64"
      sha256 "c0bb3c33230e717c23fbb50d6cb9047756b87f2894c81ea684312e15171a578a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6161/magpie-cli-linux-amd64"
      sha256 "d989cb799b58596851fc6dc395ca574c068b04108d4f7b6176cf95d39ea7ab13"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
