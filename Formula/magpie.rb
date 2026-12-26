class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7741/magpie-cli-darwin-arm64"
      sha256 "d9bf1ec0855e760ce3cb580f573f8635ec9402a4c56480603843a20816fa1dd3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7741/magpie-cli-darwin-amd64"
      sha256 "7a6b3b75ca0d2add80dd1382f9ee205445c60adf18c5e09cf52b8e15e4100644"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7741/magpie-cli-linux-arm64"
      sha256 "826f335c361cb194be4dc12ff2bb9d90277981cb9ce112aa7c00f0ea86d00db1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7741/magpie-cli-linux-amd64"
      sha256 "71e2d4c5b148079afd058665f66e4dbce05855dd727f2ae43ecdffacd6f99e2b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
