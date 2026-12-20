class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6942/magpie-cli-darwin-arm64"
      sha256 "cded30456a418af7fa7e8b20c05c25b48e2720772d3266102c5c2703909c5390"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6942/magpie-cli-darwin-amd64"
      sha256 "3baef678952e2c4b090387cbf6cdd917aef0c5983e29d6c31ad15395dfd2096e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6942/magpie-cli-linux-arm64"
      sha256 "ffa47e82f2d90418c0f0ed884a35ac14578bd0ddd30bd53fbf8dbe7b64e244a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6942/magpie-cli-linux-amd64"
      sha256 "757b75660dd461dbd10c8c74adb1ff4aec837c1fc9dea492d36dd3d071f4ddfb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
