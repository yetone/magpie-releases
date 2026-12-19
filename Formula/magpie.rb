class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6833/magpie-cli-darwin-arm64"
      sha256 "c7253db041b789823da9156d0ae133f0c68279bd0cc4024a8d9fad83bce6c689"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6833/magpie-cli-darwin-amd64"
      sha256 "e6d97b7a52d9d5e2427805eac8e66e50f2bb1d8b9ddb73ddd01c287e6bdbb80d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6833/magpie-cli-linux-arm64"
      sha256 "b6127f8246c118cb5bd6ea906d7c2ae151a104ad00317cc2e264be5ac6205fae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6833/magpie-cli-linux-amd64"
      sha256 "ad393e49a8a38f4fbbc208e7351b3ae126b4037ba5be879aa6ac33e155975ac5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
