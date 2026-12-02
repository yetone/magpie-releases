class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5366/magpie-cli-darwin-arm64"
      sha256 "8688e8d082d9c588ac4b34fec81af2bc416984ffb6d6a3827b48455afe840c1d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5366/magpie-cli-darwin-amd64"
      sha256 "b37c95e3ff543ec0fe2e80eafd633d9501506bf1fdc492d8d1e8e98613bf1afa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5366/magpie-cli-linux-arm64"
      sha256 "55a07a33453e29235b1bad7714ed0dbbfcccbaf8eec8aa2662c6f628c2bff1e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5366/magpie-cli-linux-amd64"
      sha256 "e13c3d0574e024e79c23f9e1541c99ada3955974981de151efa39232e2862bd4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
