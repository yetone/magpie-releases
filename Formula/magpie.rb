class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5677/magpie-cli-darwin-arm64"
      sha256 "ec7a31a39dcbdca4064eb1368ddf61146aa9c871307db2b2c733d5ebd60d35b6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5677/magpie-cli-darwin-amd64"
      sha256 "123c98edf20ee2f3ac95062062a31e525507426bee065cbdb3f6edb4928bcae2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5677/magpie-cli-linux-arm64"
      sha256 "793eff15016d231e511c67334573bd34260e55a6a52c525b3727484f9f2d1a11"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5677/magpie-cli-linux-amd64"
      sha256 "9ac2f4b5ee3d1e92cfcde32760bdfd83dcfd29baa49514e06e07ded2401bdf86"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
