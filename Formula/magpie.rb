class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5654/magpie-cli-darwin-arm64"
      sha256 "431ce027581d429a98a80c6eabee93a8c5ab3eb3cc33280576a9de381b06d4a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5654/magpie-cli-darwin-amd64"
      sha256 "34d873bb77d131ce2aa77bf7a926108d3ec0bebc8c4d0abd2d7e2624c0daa63c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5654/magpie-cli-linux-arm64"
      sha256 "c3def72ae58ba8ea9256fb950bb345b2d438f9c15c34d975a4370031b60340c0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5654/magpie-cli-linux-amd64"
      sha256 "6d68ffa4e8c724a8cf6fa8d4c1af1a1a76f6ae7f3ed80711404c918132b8b2c7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
