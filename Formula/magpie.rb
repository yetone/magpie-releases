class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5928/magpie-cli-darwin-arm64"
      sha256 "bc405729cfaf049aa1e9baf901ec4049f7471781e7a5bba9152bc0e49f985cec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5928/magpie-cli-darwin-amd64"
      sha256 "386e7a50260e13047661311cd61e056931a9ceff2bba4a5573157bce597217e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5928/magpie-cli-linux-arm64"
      sha256 "2d8c8535bea938d2fe086fed90bf18ae034bce7702d8f361e25ccefb580042bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5928/magpie-cli-linux-amd64"
      sha256 "0231a74d9cfb200dcd271d1ccc7a003390f01baca9c59540bff5c4f1f7feb70e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
