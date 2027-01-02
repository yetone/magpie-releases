class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8282/magpie-cli-darwin-arm64"
      sha256 "90eee39285fe7eee93c77f9a7117e68738fe33f8267a670375ef5988f57aa5d6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8282/magpie-cli-darwin-amd64"
      sha256 "1b2108f7d8a557ce57c915015e6ac1cc8f58490bca8798c8c3f697ca0597b753"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8282/magpie-cli-linux-arm64"
      sha256 "5155f09fcb5766988038fd414735e7383a0610b00e7774f8cbb2f6ff0ab8f4d2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8282/magpie-cli-linux-amd64"
      sha256 "e502c33d975b38baec0f90ac921004b98259489711e2c55205ce3216265ebc7c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
