class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6497/magpie-cli-darwin-arm64"
      sha256 "9433678a9ba2bb836cc8069c5ec9b674f7c3be0f5884420aa5087049dc2d6f6c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6497/magpie-cli-darwin-amd64"
      sha256 "59020d57a1111c82ada841877e9d880ad88d097a4d0181bc9ca2797208127ff8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6497/magpie-cli-linux-arm64"
      sha256 "50e6d24965c7bf79de6caed09ad9018de55a2aeafd7bf714576e56dcd37cb767"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6497/magpie-cli-linux-amd64"
      sha256 "10c4fafde9a549245b9d32911c64d52d6fb6f83f888086e2448906a950a6fac6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
