class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5804/magpie-cli-darwin-arm64"
      sha256 "43a1514d6e02e717cfdf12343971d1a653f4fbf7bf743f7279e4cff458fbc429"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5804/magpie-cli-darwin-amd64"
      sha256 "ad9fa0bbba04ed01a4c7b863cd1c721a353eb9d0c4e25e73d8d7d14913330ce7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5804/magpie-cli-linux-arm64"
      sha256 "5f8d888ff95a3c8796922e42643d52f2c4d983e012862a439e0cb0d3db25a258"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5804/magpie-cli-linux-amd64"
      sha256 "5128c34014ae7b7536ca0651861f3778b3cabf478f116eabb393baa0242c7a86"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
