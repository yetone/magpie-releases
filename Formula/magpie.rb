class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5246/magpie-cli-darwin-arm64"
      sha256 "40228f16a58ac1f353b317998221efb35a59f0105201fcb96994e7815750ec06"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5246/magpie-cli-darwin-amd64"
      sha256 "a426a5c0730debb692ec8019f1d3837abeaec61bbc022de767a465b76b8db8cf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5246/magpie-cli-linux-arm64"
      sha256 "f5ad34e3092c47aaa547ce903846c2c52a6665c8d4288396618b0327618e87eb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5246/magpie-cli-linux-amd64"
      sha256 "a1e6f9f38eed7fac5015ebdd15e9a5e3de343b8437530194f96527e13dee5967"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
