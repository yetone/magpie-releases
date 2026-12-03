class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5493/magpie-cli-darwin-arm64"
      sha256 "50ca9c91f2c0819417ae30e9f5334fa9175b4b72495a0374685d6e62de0ab9b9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5493/magpie-cli-darwin-amd64"
      sha256 "23d44cafc0d2166018aace2f3d1fedf7c72dcf4134547e75e687923b98bfa0ef"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5493/magpie-cli-linux-arm64"
      sha256 "d6201c759346d1c290fdcdbf232b206e0a1c01e91eb7ebc09ff6837cded80716"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5493/magpie-cli-linux-amd64"
      sha256 "97e68cddf640f7fb4706594549ecc57135c30a7273e5e792cc257374c78c21ef"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
