class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5340/magpie-cli-darwin-arm64"
      sha256 "95d78324fc31f8ac05749e33847ee140a85acc212a00f1cb213245456cda6b9a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5340/magpie-cli-darwin-amd64"
      sha256 "bcb170cbadde11bb925a413d0580e3efacf3c9253d2698b3e1918043fbc6c0e5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5340/magpie-cli-linux-arm64"
      sha256 "659fe4876e2159e227fb53bf2a3d2eda7ae6c99f7bed91c8d8bb7cd95dff3481"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5340/magpie-cli-linux-amd64"
      sha256 "d28f8de52160198b396e4f98abdacb41cac9793e6f5ee3556431d3dcc8f19653"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
