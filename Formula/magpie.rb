class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7554/magpie-cli-darwin-arm64"
      sha256 "449e7a36cd367ba151e5a6cf755244b9dcb1f42e09c3f1a34060dfdc4e5dec17"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7554/magpie-cli-darwin-amd64"
      sha256 "82088c2e5d57c4b6fc62ee54762a1c58f3ba1b7cda5427c133fe7e54d743ac6e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7554/magpie-cli-linux-arm64"
      sha256 "9c073628bc312ca16be1d8c171102065c06445db73f10a7009caf473634766b2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7554/magpie-cli-linux-amd64"
      sha256 "4639a562dcca6d6b728540148cd9f9f9cb0809eca5f5e68ad5c689417b428c89"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
