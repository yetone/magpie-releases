class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8011/magpie-cli-darwin-arm64"
      sha256 "4723a01624ac83c07e97c1462328bbe5b5753ed1f01666a23414c82efe82fde9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8011/magpie-cli-darwin-amd64"
      sha256 "3202660ffa4df2feca67908253ca0ca6a30da39176e3a597f2d5a2cbd5958507"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8011/magpie-cli-linux-arm64"
      sha256 "6de8a1640f9f7cafe5fcc226844493bfa4b6e86b8d6a7806a1409fb677977e92"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8011/magpie-cli-linux-amd64"
      sha256 "c5ecdc21307add66eaf4d36401eecbbb65de4db5f83a671758e6abc024c2d0f5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
