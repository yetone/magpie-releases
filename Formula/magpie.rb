class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6182/magpie-cli-darwin-arm64"
      sha256 "4b97b48a89bd7503c7ed4e76c30318b597b1bd33896fc061c68bb4e1af9fcbef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6182/magpie-cli-darwin-amd64"
      sha256 "ba953a6fe2374b98224549153b8388e22d7e53d9cf88dc633f2196a7a8cd4b37"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6182/magpie-cli-linux-arm64"
      sha256 "50160e8500c5d5ac6d2162c2c1bc6cf61eaba19ac84b67917e0da8d2b0cb22d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6182/magpie-cli-linux-amd64"
      sha256 "4930b07009858dd28482e616b9b91e48ba6ab47115a854d676f6fb831406ea71"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
