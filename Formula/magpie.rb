class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8093/magpie-cli-darwin-arm64"
      sha256 "fb806bc8d939320c7e9efe9478c88474f4a6d8758243841916ca4f6c36f0082e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8093/magpie-cli-darwin-amd64"
      sha256 "f5adcc1d8f3e085f7a41cacd210ab3045e4b7529962c6c5323de1546549d46d9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8093/magpie-cli-linux-arm64"
      sha256 "358d8a0e05c8d0a005a49c14f3aa304c9d4dea8bc688de559061142f7d2d03dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8093/magpie-cli-linux-amd64"
      sha256 "05a6b22e2e221ced152afaeebaa7e00248d8b96be8bde6a20750de3b34db4f2e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
