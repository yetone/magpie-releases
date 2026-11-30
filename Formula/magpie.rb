class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5220/magpie-cli-darwin-arm64"
      sha256 "763b8e49bed6ccec9bc1ca7fcffc6f7a8f49fa43690695dd5d1b881af483b31e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5220/magpie-cli-darwin-amd64"
      sha256 "316daa64342ef44e93c0d95d3bb483a5c03f1a11b661cb3afd2703010abad99b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5220/magpie-cli-linux-arm64"
      sha256 "e175ec2d0952d1e20bc1fbf177190314338424b83a305ab27ee30fac81d4c6e0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5220/magpie-cli-linux-amd64"
      sha256 "359d10aba506ff2250b911528e328450ef735da04d961908c50ac8565e7333c1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
