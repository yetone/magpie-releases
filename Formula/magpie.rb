class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6135/magpie-cli-darwin-arm64"
      sha256 "307bddd7bc6f9efbc75540a37247e0bd02f48fc25472af7e2d95840583a20c96"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6135/magpie-cli-darwin-amd64"
      sha256 "b51601d4d7d3cbab68c623dc43c3d88d301902dbc696952c1a0db3d0968417d4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6135/magpie-cli-linux-arm64"
      sha256 "fd16e6f9077aa07eff239d672135ad9ae6ec0249d02f00d39ef5ac27e37b676c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6135/magpie-cli-linux-amd64"
      sha256 "1c48ce9adbcc442d2dfee4a0c1bdf80cd30ba5d05343b87088a8f40d7f159f32"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
