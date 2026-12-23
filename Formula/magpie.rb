class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7234/magpie-cli-darwin-arm64"
      sha256 "9460219d7c1307874685d404483ae896d4a87507f3f775949a80c61c85e7e589"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7234/magpie-cli-darwin-amd64"
      sha256 "96ed1f61924851d3ff3bb118b3d2c949740f9e5de0b69b023f02319268ee9bac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7234/magpie-cli-linux-arm64"
      sha256 "fb0ee4d9005c6d7f47379d5cb1fbd9133717bb2d86a34595536453750ddbdb2d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7234/magpie-cli-linux-amd64"
      sha256 "db8471d6042977566ad452fcc2b1334929485c267233c82078826d75ddaa6cf4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
