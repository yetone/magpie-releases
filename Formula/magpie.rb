class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8027/magpie-cli-darwin-arm64"
      sha256 "7a9398bcfbcdc3cb337fa6a78237cdbfa1f6ba887972672c33eaa0ef14ffcf18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8027/magpie-cli-darwin-amd64"
      sha256 "14b10fd2648310a22a2eee49626ed228146078a961c4e2edb4bc1498c59bb761"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8027/magpie-cli-linux-arm64"
      sha256 "b52eb7e9ca22edd70eb0834af283d6a28e3279d46eb5eaa7395ba4476f15c203"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8027/magpie-cli-linux-amd64"
      sha256 "4be989a41c38e5744bf581f4d6ec0909764b48a5b85b05ef611516c495d6f4d3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
