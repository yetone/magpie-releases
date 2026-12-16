class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6618/magpie-cli-darwin-arm64"
      sha256 "8192ef5ee8b2d58370e5402c20dff640079aa45e7422f7200881869b6b858aa9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6618/magpie-cli-darwin-amd64"
      sha256 "6e64d94d91a951e3b71d9d12bf8ab4e2ef0770a05d2c0894c59a22e327a44f4b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6618/magpie-cli-linux-arm64"
      sha256 "878f8e8889b9f2b8543162d25f417cc992aff93b19a6b178a8722628b4f5d742"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6618/magpie-cli-linux-amd64"
      sha256 "5362311e48f5e66bdaf85e8763dc5ad7f5a05ca4c315a40ec012c0fddd1275e5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
