class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5942/magpie-cli-darwin-arm64"
      sha256 "ac5e8b288c50b61c9851beaac481137213c741e970cca80dcd7fbbc4caf606c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5942/magpie-cli-darwin-amd64"
      sha256 "673b1fd10c46ecadc9085fc22a2442c9add12f8c8677838539c70c0ee009cac0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5942/magpie-cli-linux-arm64"
      sha256 "6441719f60adde6824573ab7461c33670aa7f5ac57d579f844a2b368f0a4ac77"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5942/magpie-cli-linux-amd64"
      sha256 "2c02d7816902a68c8d1390ec37cf5138ab4b1aa378316b44136ebc2bf8c6ce13"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
