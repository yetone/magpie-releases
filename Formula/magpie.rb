class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5319/magpie-cli-darwin-arm64"
      sha256 "63969b491f6f9ad1ca669075a7c8b6fffa10b79a0c702eeb7d0ef261708ac312"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5319/magpie-cli-darwin-amd64"
      sha256 "5af41a0a96617308daeac41cda0085c6224729e6418e6706ada1ced43d332b50"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5319/magpie-cli-linux-arm64"
      sha256 "c963d0906bf683f73839b86d277bc02384ccb1e8646f1b46f07466ea9365f948"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5319/magpie-cli-linux-amd64"
      sha256 "17c242e7a1688a728a06b895d6768898c53411809e7b5603c466284f333803b6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
