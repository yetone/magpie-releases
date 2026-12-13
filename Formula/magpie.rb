class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6422/magpie-cli-darwin-arm64"
      sha256 "18c81a0a06dae954780e6e0368e7fa0f58ddaa019be221f5baa5244803aa2ffc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6422/magpie-cli-darwin-amd64"
      sha256 "23ce99836da741b0493fda5c657e27add4e00612ba8cad8c68f3108990e498ca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6422/magpie-cli-linux-arm64"
      sha256 "5cf271e9a5e1d4a3cb4fa11550157e00bab06e105c3df911e6b4bc22a55cd7e5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6422/magpie-cli-linux-amd64"
      sha256 "4e3b2c22af368b3d0e07967baf727fb79e9ae470f9173ce7a7bd68367355b32a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
