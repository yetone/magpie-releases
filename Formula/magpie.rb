class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7847/magpie-cli-darwin-arm64"
      sha256 "c444bfae0583bceead52641c85d7773ee675ecf602fd3665ef079e18841711d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7847/magpie-cli-darwin-amd64"
      sha256 "9867e63d17a90ac3128ee575615faf9f0bff911d55cddf150378474c26b10485"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7847/magpie-cli-linux-arm64"
      sha256 "0174d47aa2f42cdf76d1b90cd19ae4e976de856622300583403987dda466ed59"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7847/magpie-cli-linux-amd64"
      sha256 "9a92c95fc8a5d56072d0f2d134adcfe2d3d595ad779a37e747398aeaac45009f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
