class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8131/magpie-cli-darwin-arm64"
      sha256 "c1ab6d0380db4376f76b65c39ce46965a2b92d5d0d180ff3de9b33439f4bafb8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8131/magpie-cli-darwin-amd64"
      sha256 "6c4c68df5cc9cdec40b46dd1d26936edef9cac1f26be3fe725f7d471a6e82f00"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8131/magpie-cli-linux-arm64"
      sha256 "af3cd326967106333cd799928ee9574550ba9ebff249a7fb9cc57fc20f3dd8a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8131/magpie-cli-linux-amd64"
      sha256 "9f759740ed9e7c8fc11209333ba0fe8b650dfcf3a2281888a18b2c25b88a16bc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
