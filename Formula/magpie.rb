class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5568/magpie-cli-darwin-arm64"
      sha256 "d5073ba20127ba3286ffb9100e6c65b9e1bf8cca411edf1f2073e418f70f004d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5568/magpie-cli-darwin-amd64"
      sha256 "f8bb6b92669f18eed84c4fa0d0fa9f37d4f676218f7b998bb15fdc0d97abfc86"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5568/magpie-cli-linux-arm64"
      sha256 "687a062400a0aad6511b1ea393bdd27b1bf0bf2f0b1e5e9d747ae53ff283be15"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5568/magpie-cli-linux-amd64"
      sha256 "691f53be218fed2199e7c51818cb05e04ae04e7f43b199419b8354ae8c8b8920"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
