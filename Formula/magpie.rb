class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8148/magpie-cli-darwin-arm64"
      sha256 "05b176ab8080daa6c1ca6c8083bcfa1e9008dc3d35b0a33c64507e21822bc773"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8148/magpie-cli-darwin-amd64"
      sha256 "6d1aa16b2e8271d00cf3be1e3a35335bc9f59e353726007e32910bd3542972a5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8148/magpie-cli-linux-arm64"
      sha256 "86cb8c3c92abfddc493829f60d96646368f25ae40c0c4086974717c945b7f984"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8148/magpie-cli-linux-amd64"
      sha256 "27320bc2bb44bc7f514edc119a3736ebe197e499cbd2804ec598c1f52ae021c2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
