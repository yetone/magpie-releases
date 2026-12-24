class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7527/magpie-cli-darwin-arm64"
      sha256 "08ad9abc84d3a1baf74198e54242df3cfc8aea90e3ce38524f0bd6c3c5164cda"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7527/magpie-cli-darwin-amd64"
      sha256 "880ef9b068f355e1b6f94cd0bca2f02dc6cc5bdf0ad9e61c1f8bb7322d8ae03f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7527/magpie-cli-linux-arm64"
      sha256 "13092fc78efd4f5c29035b8de5ac322a520a274c64612ef33235b4df73455b4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7527/magpie-cli-linux-amd64"
      sha256 "6b483cd7de6ddd7703f3cf05bac66abb451c9d01c6bccc45420a86a2cf7f3769"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
