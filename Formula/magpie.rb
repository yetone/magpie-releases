class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7164/magpie-cli-darwin-arm64"
      sha256 "cd0266889de0685195a01a72f158a6e869995ce1a5fec291f0c2caf7711f2f12"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7164/magpie-cli-darwin-amd64"
      sha256 "e2512ecae9a9b1409c1de975cb9f1357d199226f370b538f8959b5eea69cd2a7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7164/magpie-cli-linux-arm64"
      sha256 "ec66ca2a2e1282c3ddc6173cddb7865e4934ea9c073f018764a19cdca94cae25"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7164/magpie-cli-linux-amd64"
      sha256 "433e6e471eedf3c9e1002bdc8841ed7d1572d10cd616779798a0f8539ced8164"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
