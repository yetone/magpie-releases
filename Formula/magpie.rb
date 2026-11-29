class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5101/magpie-cli-darwin-arm64"
      sha256 "d93b550bf7d1f8167277392a2c9d435cc066030c62b6b819fa5797c032034143"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5101/magpie-cli-darwin-amd64"
      sha256 "b948792e0534a9d2e78eef28b11c8d36467623509cec74c440a63f303d61f1be"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5101/magpie-cli-linux-arm64"
      sha256 "2716a1ea359bfb322446cc54041ab1763bd747b786ce15842b1213ecfea0943a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5101/magpie-cli-linux-amd64"
      sha256 "5710fe7efd7917926166de6dde069776c2f9979ac1d4a11da4d96cedb90b79c6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
