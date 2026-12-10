class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6074/magpie-cli-darwin-arm64"
      sha256 "1a1110d46afb140f960f89db4f88e178985a06fb3a72819f7bd0741d9238e28b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6074/magpie-cli-darwin-amd64"
      sha256 "d09a0cd692e9814feb0170d41c08e33a0291b282ecbd85c652efaa3bf59d148c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6074/magpie-cli-linux-arm64"
      sha256 "90885e5a0f24432c7e42f834900f8e982bf3ed339cb6e169dec3e9a9f6328c04"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6074/magpie-cli-linux-amd64"
      sha256 "83f3dec4dbfe77f1c7838a911dfffcdbf146875a34a90ad19482a51e61e8a7b0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
