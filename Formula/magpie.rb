class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6783/magpie-cli-darwin-arm64"
      sha256 "31eb9a09214326e5fab629e40c8019fef8bef1e92bd4e8000ae40ebb5396a7ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6783/magpie-cli-darwin-amd64"
      sha256 "4da54b883cefb4ca04927918672331805975a9247e060ed73d2ada9f0346f879"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6783/magpie-cli-linux-arm64"
      sha256 "0f2c5a4f6d7495a100e04c2d0a797605806e731ce2c55c68a128d26649758459"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6783/magpie-cli-linux-amd64"
      sha256 "f4b1320c3ada9134e460bc5ffea7c001933711f80a043558aaafcc0e73e41d32"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
