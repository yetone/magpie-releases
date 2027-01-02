class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8275/magpie-cli-darwin-arm64"
      sha256 "1e65e35ae0ff246e777293233c5ed0455122b4457123bcd872b361f7db18f32f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8275/magpie-cli-darwin-amd64"
      sha256 "70de3b3f878ebb33adaf7d5cd7cdd7f8f63346c5092c3d425c312d4c7ad2cd54"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8275/magpie-cli-linux-arm64"
      sha256 "78539a4e8411be335d45b08d6fec0ae7cdda9c325a30058c280f8ca606526f84"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8275/magpie-cli-linux-amd64"
      sha256 "29d18dcd1d604d627bf9681ca730cf78f08f6cdf75a24e01763893298af8207b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
