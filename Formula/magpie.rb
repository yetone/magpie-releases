class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5434/magpie-cli-darwin-arm64"
      sha256 "000b039be8fdd0e2823deef1a7a72a8c73e38dc56fd00660c3df29ff3688fe9a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5434/magpie-cli-darwin-amd64"
      sha256 "7a77df872ab3bd6d7b4b5a4d39c4609da752cc2223fcfe7d512ed05b5c03bedd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5434/magpie-cli-linux-arm64"
      sha256 "ac67ffd7dc3414acea8bd64ae39927c46a232079d40deb38c583e190501c3494"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5434/magpie-cli-linux-amd64"
      sha256 "1083da0855b3aac402ada379063865a7a6bcd5950abc4f8f0133178eeb8d1e4f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
