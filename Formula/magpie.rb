class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5859/magpie-cli-darwin-arm64"
      sha256 "92c2f100271f17f38d07ef5a66cf919b6a088ee65b7e2a8b826628f6186ba785"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5859/magpie-cli-darwin-amd64"
      sha256 "e819b1e420ce06373c43344dafe6ed9c6b80eaf147a73ab1e07a38dfad1f0930"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5859/magpie-cli-linux-arm64"
      sha256 "8d98052e4421ae50304c2d1b71608abd950784a4ca225bfedd012e6db87d141f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5859/magpie-cli-linux-amd64"
      sha256 "2e948da53509e78d6635f0fb68bbdee2faa1541eda360fb9bfd5cc7a96a93c07"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
