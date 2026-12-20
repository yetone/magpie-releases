class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6888/magpie-cli-darwin-arm64"
      sha256 "6d8b745da293001ab4ebd8f72752cad54a759c62b1ef2ceb99944601cb4d3afc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6888/magpie-cli-darwin-amd64"
      sha256 "465e98725b426221c7bc8231013c28b0abfb271ba97fe7d2bfdd15901b9659a7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6888/magpie-cli-linux-arm64"
      sha256 "9b7e2fe5dd60371128f67c83e947c6e4b7f0724683129c7855b2ce91fe7139df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6888/magpie-cli-linux-amd64"
      sha256 "cf16eb65551c1aa74ac0a147c5233e26794bbaa4baa34940ead5ee24c69e3004"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
