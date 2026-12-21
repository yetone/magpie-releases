class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6997/magpie-cli-darwin-arm64"
      sha256 "21d50c1f18135d9c30ca3eb0ca7920cb4a0bf5f500337dd573593354ef9f45f9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6997/magpie-cli-darwin-amd64"
      sha256 "893e2227161570ef9fccf317f41b35dd54f9237d9eb5a871ba5871ff119ba0d6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6997/magpie-cli-linux-arm64"
      sha256 "ef516c89a5212efcc5921575af8e1fb10b7b51eaad37ee0a652fee84c5eabad0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6997/magpie-cli-linux-amd64"
      sha256 "167eac447c841f4215b794119ed55fe4b5346f4566e6fc126f104aa0dc9ab185"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
