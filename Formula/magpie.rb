class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6932/magpie-cli-darwin-arm64"
      sha256 "b4125f564e83cf87d185531510b3a9345791e72f5d17775168123c90f83b71ac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6932/magpie-cli-darwin-amd64"
      sha256 "e964b3a27b9d200b7d0558d4ea37d83d5ff4c6d8f9aa6bae28ae1b12081bb2da"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6932/magpie-cli-linux-arm64"
      sha256 "88743443c851652476f24a1b7d2702688f147a517015334c187085b11175401f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6932/magpie-cli-linux-amd64"
      sha256 "7be571ba57b5c44ad55f582ab82adfb41bc36b1a86479837f237b70a936e0342"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
