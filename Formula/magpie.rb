class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6526/magpie-cli-darwin-arm64"
      sha256 "d31b1ad6d0515674568831e1b8f18db1f0978804b95a82b71bd78d62fd424363"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6526/magpie-cli-darwin-amd64"
      sha256 "c0bd40537cf52229fe7a331684253318f7e56575e1c3ff24039d83987ebea6fb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6526/magpie-cli-linux-arm64"
      sha256 "049c6ab4b9ae2c2e6c16f1fbdce8ca061a73c7413e723c3b86605512117190c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6526/magpie-cli-linux-amd64"
      sha256 "3d2c3c6d0464845538b6e52f07e27e40cf505eb192035e12687a582022a97bd8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
