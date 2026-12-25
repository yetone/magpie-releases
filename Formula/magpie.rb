class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7568/magpie-cli-darwin-arm64"
      sha256 "d5f65bef7c9f87d71f9617d31070f11f48af3d1e475810c9b9563d7f0b350c95"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7568/magpie-cli-darwin-amd64"
      sha256 "539ca1ec3b36a2f4e8f6b34a727d256cf1c2471bccca8a66acf4ffae87d4fd1c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7568/magpie-cli-linux-arm64"
      sha256 "f8e6dc5e2b090774cf24211a222ef6b1a52b141b275016c42de5e551351ffcd4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7568/magpie-cli-linux-amd64"
      sha256 "28b30e5839875be53a6f52ca9b0195afd3136041e85b090b11177bb9e3a691ff"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
