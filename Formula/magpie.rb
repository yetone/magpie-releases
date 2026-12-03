class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5542/magpie-cli-darwin-arm64"
      sha256 "dd12f9e640febf01d3f1740b28b22779b0de9ea24e453878c9527c5970fac696"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5542/magpie-cli-darwin-amd64"
      sha256 "efacec174bb292028055230c03387e1ded3e3447e04373cd3066c3a2abe61cbf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5542/magpie-cli-linux-arm64"
      sha256 "36e80e96e7181a5f9358a696a18eee24328a0b4a03828e4f48260f2d2ebb0d2d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5542/magpie-cli-linux-amd64"
      sha256 "1222acc1d6791fc4abc4bc55e5f34ef5c4a02df4e27bec90f4ef9ad046b55852"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
