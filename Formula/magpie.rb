class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5503/magpie-cli-darwin-arm64"
      sha256 "eb294319332799231828becf83d29a8c73edc52cac60abb72766bc0ea6d2ea26"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5503/magpie-cli-darwin-amd64"
      sha256 "d026637a69b3fbe4b4d97b75c44edab8e0b46e8bc4029d9dccaff7292ea83e5c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5503/magpie-cli-linux-arm64"
      sha256 "3ab035a6976206760b639231bc2a9c8409b8c6505104a92bba6ebad49f360f67"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5503/magpie-cli-linux-amd64"
      sha256 "87b7ef773a1488073030adeb16499a03fc262ec4da0cc89bff9dcdb39ef0ca07"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
