class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5780/magpie-cli-darwin-arm64"
      sha256 "c1f80f24affab0f8ba69ed9817589224ef06edf6305f2a685c2c19ecb106666f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5780/magpie-cli-darwin-amd64"
      sha256 "3805e2123107da39eb5a3a7971018642fa8b0d1994bb12039d274b33d0c1b61e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5780/magpie-cli-linux-arm64"
      sha256 "3c404868ba7617a126ba8ac20098f6ad5b59e55b4fc67da0e38360054bd4d6e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5780/magpie-cli-linux-amd64"
      sha256 "0eb10f25232747cdec03d1d068791f471e8ba67734ebdac350337cae3bdbef38"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
