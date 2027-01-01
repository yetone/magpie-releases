class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8213/magpie-cli-darwin-arm64"
      sha256 "5c74d47b63e1475f2e10e0a3ea2c2ca62626fd632cd8a647fb96ca7229ed654a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8213/magpie-cli-darwin-amd64"
      sha256 "4b7e5950047e3b1e63dd435355ad8bd06de5f8a7633a0bec6d8910f6f56a1023"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8213/magpie-cli-linux-arm64"
      sha256 "b8cebcd9b622cb279333017bdfbe41f2202b6b020efb5f9d5f2579c32781d68c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8213/magpie-cli-linux-amd64"
      sha256 "958df79576b41bd7b65f69c99a490c3767a95ea1b4cba6e49af2d7efcd807ced"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
