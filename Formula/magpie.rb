class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6587/magpie-cli-darwin-arm64"
      sha256 "2a0c32b57aeddc6bfd7268cebc9766afb126cafbd7f4461f1a96e08debc70c12"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6587/magpie-cli-darwin-amd64"
      sha256 "64118f0d13c973f19a7bb1bf5db549e9a9613d481be6faa2f7ffa6f7a5022468"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6587/magpie-cli-linux-arm64"
      sha256 "f5ae0b81e131613c47d8fc9a84f63c61f23af2300ce87ca4aeabb1b3ba59f4d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6587/magpie-cli-linux-amd64"
      sha256 "13e9f5536a4a9f72a52e8191607ffb6951097342402d7b7f51622fc151fc5556"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
