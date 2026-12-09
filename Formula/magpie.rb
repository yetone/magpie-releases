class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5985/magpie-cli-darwin-arm64"
      sha256 "9d580736ee62b342334ce8087eaf06793f7541e1451f770e5e3442f8ca5e2f92"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5985/magpie-cli-darwin-amd64"
      sha256 "8361e955716c813c2aaa4a9f215bffe307710f1ca5ba1de0ec9f362915377b3d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5985/magpie-cli-linux-arm64"
      sha256 "ac15de6841d53522fbfbac4c41916dd6ecf9e9bac04233586b3be54797423fbc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5985/magpie-cli-linux-amd64"
      sha256 "5bd3df80b5c115629157ff187005f2a5735755a496265d50823605d5b3802440"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
