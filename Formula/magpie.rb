class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8102/magpie-cli-darwin-arm64"
      sha256 "e693daa44a10575002a9e3469f3b88f87bfbcb26fd24efbf4a025a5abd2af30f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8102/magpie-cli-darwin-amd64"
      sha256 "9c7b5a41328544849c948075f56005ad81283d8934efdc24105c7028b35493f4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8102/magpie-cli-linux-arm64"
      sha256 "8e9ae623003a5c31638ec8311fe5687373e9aade1a8ef884a46440309ff69d2b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8102/magpie-cli-linux-amd64"
      sha256 "72ef7f0436af2833112f1ba1c3ab107405440c3955cf7a6deff39692a6d13daf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
