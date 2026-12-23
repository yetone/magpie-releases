class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7273/magpie-cli-darwin-arm64"
      sha256 "bfeee8e82a8ed93249b9d1cfe4088e36de5b08921813b25c8322f26310a12a96"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7273/magpie-cli-darwin-amd64"
      sha256 "0d2a411dbba9966a711539a6ffd320c06c95f11a77808b7ddaa32edf1ae1479c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7273/magpie-cli-linux-arm64"
      sha256 "b85cd14a440fe1703583726bd67f8664c6b957b13623eadc05185dab0973edc2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7273/magpie-cli-linux-amd64"
      sha256 "7f3bc4e6f87a74056acba121c0d0d9bbad24383d3b2689aafabf526616213893"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
