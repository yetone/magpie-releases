class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5238/magpie-cli-darwin-arm64"
      sha256 "8c49e2d0ca2c619c367e53841509df897a18a21299201708412a95087ec9c775"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5238/magpie-cli-darwin-amd64"
      sha256 "6231c7ab6df1268b27498e4582f1ddf0268fb4a5184b83538a4cd2efee3f94f5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5238/magpie-cli-linux-arm64"
      sha256 "c20b7633134b09af841af473c914480ee804e75a310fd15e4750174e4f32c62a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5238/magpie-cli-linux-amd64"
      sha256 "ffa62a037133b2596e0ef126d291c036f103a4352b366c0b892697c69b24d21d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
