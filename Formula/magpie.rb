class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7781/magpie-cli-darwin-arm64"
      sha256 "41149ab5b452508b4047b9c8979045527c1f8d285437bc7bf7348388f9a9afaa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7781/magpie-cli-darwin-amd64"
      sha256 "a0c99e9cf9c2c71fd9153727b39914fa05d06b0ddace38dc12ee6aa67f97e665"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7781/magpie-cli-linux-arm64"
      sha256 "1f989ba629833a3e5afdc31d876bec48b3568dd4dd423f22a734ce7414cef496"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7781/magpie-cli-linux-amd64"
      sha256 "a5de3ac4c8c71092ab6469e4ff1318a4742f76117fac17daa2275fb0c44fbfed"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
