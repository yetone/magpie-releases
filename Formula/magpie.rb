class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7932/magpie-cli-darwin-arm64"
      sha256 "c1929130d19e597f518c5d7173bfd1f7d09ef18548d141098f48031a4341af90"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7932/magpie-cli-darwin-amd64"
      sha256 "8e42d2493dd15fd21c6217449f76bb0bdc288af3c56ece68747dbf8e17edc9aa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7932/magpie-cli-linux-arm64"
      sha256 "d5eb1d2312e824e66085f5456f240250d12bd79a01c8213d880a49e3b148bca7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7932/magpie-cli-linux-amd64"
      sha256 "dfc564203fb06ac3d6be7465c2982148a10931d8839127e669173734d94db1d8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
