class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7021/magpie-cli-darwin-arm64"
      sha256 "08622a4b6a5825fc5b58a0dee0ea5b4fcb67e86840e93a76324ec011ef1b824c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7021/magpie-cli-darwin-amd64"
      sha256 "eab7b5cc9210105889c96cc0bcbb10e21d87c5fc85bb122c269fdfdb0a74f3e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7021/magpie-cli-linux-arm64"
      sha256 "2969064718ac512957364a83f8c2c27beebcdb541930a976b6ca2dc58844d1fc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7021/magpie-cli-linux-amd64"
      sha256 "2d2fe7a105ece99c6b88dc96e1d581bb020d5130445b04be1f69d9fac2c585ee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
