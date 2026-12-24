class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7359/magpie-cli-darwin-arm64"
      sha256 "bddfe6e41f6fbad934b9c9f71b0b047f6bcb23c5d8935da04c90bbd2675b786f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7359/magpie-cli-darwin-amd64"
      sha256 "9c84eb165d12fd6108e853ee9963c42a4d803fe7ace7757389e81a96294c1293"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7359/magpie-cli-linux-arm64"
      sha256 "4fd690c8bda16b10f77b9c36926d84923fd61f227e73fc08caa480059da101de"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7359/magpie-cli-linux-amd64"
      sha256 "6d6681dc070a603e95f93d3ce5216fc935be409934cb3b94bca5d2c3c93807e5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
