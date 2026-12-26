class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7771/magpie-cli-darwin-arm64"
      sha256 "e9a1d089ce536c21d8f1aebc43592d1e08d61d832e492c4f0bf8937779dc9e73"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7771/magpie-cli-darwin-amd64"
      sha256 "839deee1eb263a9b674e191922d6bef26e448322845b53f9580e47648b6f2566"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7771/magpie-cli-linux-arm64"
      sha256 "755f4039229d39373b6fbe455d2c9f72fbca44c237f31e1b9463b9f4889eb517"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7771/magpie-cli-linux-amd64"
      sha256 "6ed57edb77f14185dea68dc03f976b6de3dbca851530acf3867a2e64501d89f4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
