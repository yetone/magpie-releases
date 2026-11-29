class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5095/magpie-cli-darwin-arm64"
      sha256 "4b022c59842e5208c01ced4ff1b1b93b571dea9bbdeff968dd62fd75b80bda68"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5095/magpie-cli-darwin-amd64"
      sha256 "931d26239d5b252633333879c4010a9f8b8962deef2497ea9cecdb64554d86a6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5095/magpie-cli-linux-arm64"
      sha256 "ad1c0798e31b237752901fbeee6a68300c17daebf27aaaac630f3144531d52f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5095/magpie-cli-linux-amd64"
      sha256 "ce4f1af0fc8031d054072d7881399c2f00faa33c76ce06ddce0b9560e64b93e8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
